#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"                            # 以脚本所在目录为基准定位源码
mkdir -p build

build() {
    local name=$1
    shift
    printf '\n$ gcc -Wall -Wextra src/%s.c -o build/%s' "$name" "$name"
    if (( $# > 0 )); then printf ' %q' "$@"; fi
    printf '\n'
    gcc -Wall -Wextra "src/$name.c" -o "build/$name" "$@"
}

run() {
    printf '\n$'
    printf ' %q' "$@"
    printf '\n'
    "$@"
}

run_system_demos() (
    workdir=$(mktemp -d)                                 # 将后台进程的输出放到临时目录
    trap 'if [[ -n ${bg_pid:-} ]]; then kill "$bg_pid" 2>/dev/null || true; fi; rm -rf -- "$workdir"' EXIT

    build sigint_demo
    printf '\n$ stdbuf -oL ./build/sigint_demo &\n'
    stdbuf -oL ./build/sigint_demo > "$workdir/signal.log" &
    bg_pid=$!
    for _ in {1..50}; do
        if grep -q '工作中' "$workdir/signal.log"; then break; fi
        sleep 0.1
    done
    grep -q '工作中' "$workdir/signal.log"              # 等到程序安装处理函数并进入循环
    run kill -INT "$bg_pid"                             # 模拟 Ctrl+C，只向本次启动的进程发信号
    wait "$bg_pid"
    bg_pid=
    cat "$workdir/signal.log"
    grep -q '收到退出信号' "$workdir/signal.log"

    build pipe_demo
    run stdbuf -oL ./build/pipe_demo | tee "$workdir/pipe.log"
    grep -q '子进程收到: hello from parent' "$workdir/pipe.log"

    build shm_demo -pthread
    run stdbuf -oL ./build/shm_demo | tee "$workdir/shm.log"
    grep -q '子进程读到: shared memory message' "$workdir/shm.log"

    build Multithread_demo -pthread
    run ./build/Multithread_demo | tee "$workdir/thread.log"
    grep -Fxq 'final counter = 4000000 (expected 4000000)' "$workdir/thread.log"

    build tcp_demo
    local port=${LAB06_TCP_PORT:-8888}                    # 如果端口已被占用，可指定另一个端口
    printf '\n服务器地址 127.0.0.1:%s\n' "$port"
    timeout 15s stdbuf -oL ./build/tcp_demo <<< $'1\n127.0.0.1\n'"$port" > "$workdir/server.log" 2>&1 &
    bg_pid=$!
    for _ in {1..50}; do
        if grep -q '等待客户端连接' "$workdir/server.log" || ! kill -0 "$bg_pid" 2>/dev/null; then break; fi
        sleep 0.1
    done
    if ! grep -q '等待客户端连接' "$workdir/server.log"; then
        cat "$workdir/server.log" >&2
        return 1
    fi
    printf '客户端发送 hello from lab 06，收到回显后输入 quit\n'
    timeout 5s ./build/tcp_demo <<< $'2\n127.0.0.1\n'"$port"$'\nhello from lab 06\nquit' > "$workdir/client.log"
    wait "$bg_pid"
    bg_pid=
    cat "$workdir/server.log" "$workdir/client.log"
    printf '\n'
    grep -q '收到回显: hello from lab 06' "$workdir/client.log"
)

run_media_demos() {
    # pkg-config 提供依赖库的头文件与链接参数，拆分为 GCC 所需的独立参数。
    local -a probe_flags player_flags
    read -r -a probe_flags <<< "$(pkg-config --cflags --libs libavformat)"
    read -r -a player_flags <<< "$(pkg-config --cflags --libs libavformat libavcodec libavutil libswscale sdl2)"
    build probe "${probe_flags[@]}"
    build player "${player_flags[@]}"
    run ffmpeg -hide_banner -loglevel error -y -f lavfi -i 'testsrc2=size=960x540:rate=60' \
        -t 12 -c:v libx264 -preset ultrafast -tune zerolatency -pix_fmt yuv420p build/sample.mp4
    run ./build/probe build/sample.mp4                  # 输出容器、编解码器、像素格式与分辨率
}

case ${1:-} in
    system) run_system_demos ;;
    media) run_media_demos ;;
    play) run env SDL_RENDER_VSYNC=1 ./build/player build/sample.mp4 ;;
    *) printf '用法: bash %s {system|media|play}\n' "$0" >&2; exit 2 ;;
esac
