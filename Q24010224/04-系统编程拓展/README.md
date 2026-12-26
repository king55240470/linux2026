# 06 · Linux 课堂演示程序实践

## 实验信息

- 学号：Q24010224
- 完成日期：2026 年 12 月 2 日
- 环境：UTM Ubuntu 24.04.4 LTS ARM64，GCC 13.3.0，FFmpeg 6.1.1，SDL2 2.30.0
- 材料：课堂提供的 linux coding 材料，含 7 个 C 程序和 5 份配套课件。此项为课堂拓展练习。

## 一、信号、进程通信与线程

在 Ubuntu 上编译并运行了以下四个程序。

| 源码 | 实际结果 |
| --- | --- |
| [`sigint_demo.c`](src/sigint_demo.c) | 向演示进程发送 `SIGINT` 后，程序打印 `收到退出信号，清理资源后退出。`，退出状态为 `0`。 |
| [`pipe_demo.c`](src/pipe_demo.c) | 子进程从管道读到 `hello from parent`。 |
| [`shm_demo.c`](src/shm_demo.c) | 子进程等到信号量后，从共享映射读到 `shared memory message`。 |
| [`Multithread_demo.c`](src/Multithread_demo.c) | 四个线程各加一百万次，主线程 `join` 后打印 `final counter = 4000000 (expected 4000000)`。 |

- **信号。** `sigaction` 注册 `SIGINT` 和 `SIGTERM` 的处理函数。处理函数只给 `volatile sig_atomic_t` 标志赋值，主循环检查标志后自行退出。`kill -INT PID` 发送的就是终端按 `Ctrl+C` 时使用的信号。
- **管道。** `pipe(fd)` 返回读端 `fd[0]` 和写端 `fd[1]`。`fork()` 后父子进程各关闭不用的一端，父进程 `write`，子进程 `read`。所有写端关闭后，读端读完剩余数据就能看到 EOF。
- **共享内存。** `mmap` 使用 `MAP_SHARED | MAP_ANONYMOUS`，让 `fork()` 后的父子进程访问同一片匿名映射。`sem_init` 的第二个参数设为 `1`，供两个进程共享，初始值 `0` 让子进程在 `sem_wait` 阻塞，直到父进程写完并调用 `sem_post`。
- **互斥计数。** `counter++` 涉及读取、加一和写回，互斥锁保护这个操作。工作线程对计数值的读取也需要同步。

管道和共享内存示例的子进程以 `_exit` 退出，重定向输出时，`printf` 留在缓冲区里的文字可能丢失。用 `stdbuf -oL` 将标准输出改为按行刷新，日志就能记录子进程打印的消息。

![信号退出、管道和共享内存通信、线程计数](screenshots/06-system.png)

### 给课堂示例补上读取保护

原例用互斥锁保护 `counter++`，但线程结束时直接读取 `counter` 用于打印，此时其他线程可能还在写。一次得到 4,000,000 不能排除数据竞争。主线程在全部 `join` 成功后读取最终值，这与工作线程提前打印是两个时点。

[对照版](counter_checked.c)在递增时一并取快照，释放锁后再打印，并检查线程调用的返回值。四行快照的输出顺序可能与取样顺序不同。运行 `cc -Wall -Wextra -pthread counter_checked.c -o counter_checked && ./counter_checked` 可验证末行。原截图和日志对应课堂原例。另见[线程数与吞吐量](../05-服务器实践/benchmarks.md)。

## 二、TCP 回显

同一个 [`tcp_demo.c`](src/tcp_demo.c) 启动两次。服务端选择 `1`，在虚拟机内监听 `127.0.0.1:8888`，用 `socket → bind → listen → accept` 等待连接。客户端选择 `2`，在同一台虚拟机用 `connect` 连接，发出 `hello from lab 06`。服务端 `recv` 后用 `send` 原样返回，客户端打印 `收到回显: hello from lab 06`。输入 `quit` 后客户端关闭连接，服务端也退出。

`accept` 返回一个专门用于本次通信的描述符。原监听描述符用于接收连接。示例用一条短消息演示回显，实际处理 TCP 数据还需考虑分段读取和部分写入。

![TCP 客户端和服务端在虚拟机内完成回显](screenshots/06-tcp.png)

## 三、FFmpeg 探测与 SDL2 播放

用 FFmpeg 的 `testsrc2` 生成一段 12 秒测试视频。编码选 `libx264`，像素格式选 `yuv420p`，与课堂播放器的纹理格式相符。

- [`probe.c`](src/probe.c) 用 `avformat_open_input` 打开文件，调用 `avformat_find_stream_info` 补读流信息，再通过 `av_dump_format` 输出。实测得到 MP4 容器，视频流为 `h264`、`yuv420p`、`960×540`、`60 fps`。
- [`player.c`](src/player.c) 用 `av_read_frame` 读取压缩包，调用 `avcodec_send_packet` 和 `avcodec_receive_frame` 解码，再把 Y、U、V 三个平面交给 `SDL_UpdateYUVTexture` 渲染。Ubuntu 桌面上出现了运动的测试图案，播放结束后程序打印 `播放结束`，退出状态为 `0`。

启动播放器时终端出现了 EGL/Mesa 的驱动提示，实际窗口仍然显示了测试图案。该示例直接使用解码后的 YUV 平面，未实现通用像素格式转换和按媒体时间戳同步，复现时使用脚本生成的样片。

![FFmpeg 探测 MP4 视频流](screenshots/06-ffmpeg-probe.png)

![SDL2 窗口显示测试视频](screenshots/06-ffmpeg-player.png)

## 四、复现命令

在 Ubuntu 中进入本报告所在目录，执行以下命令。`play` 这一步在 Ubuntu 桌面终端运行。

```bash
sudo apt-get install --no-install-recommends -y build-essential pkg-config ffmpeg \
    libavformat-dev libavcodec-dev libavutil-dev libswscale-dev libsdl2-dev
bash run-demos.sh system  # 编译并验证 5 个系统编程示例
bash run-demos.sh media   # 编译视频程序、生成样片并探测
bash run-demos.sh play    # 打开 SDL2 窗口播放样片
```

`src/` 保留教师示例原件。脚本用 `-Wall -Wextra` 打开编译警告，线程和共享内存示例使用 `-pthread`，媒体程序通过 `pkg-config` 获取头文件与链接参数。可查看[系统编程日志](results/system.txt)、[视频探测日志](results/media.txt)和[播放日志](results/player.txt)。
