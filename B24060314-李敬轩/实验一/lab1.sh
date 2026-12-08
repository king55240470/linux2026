#!/usr/bin/env bash
set -euo pipefail

run() {
    printf '$'
    printf ' %q' "$@"
    printf '\n'
    "$@"
}

heading() {
    printf '\n[%s] 李敬轩  B24060314\n' "$1"
}

directory() {
    cd "$HOME"
    heading '01 目录操作'
    run pwd
    run cd ~
    run mkdir 0314
    run cd 0314
    run mkdir cs
    run ls
    run rmdir cs
    run ls
    printf '\n'
}

files() {
    cd "$HOME"
    heading '02 文件操作'
    run cd ~
    run touch 李敬轩.txt
    run ls
    printf '%s\n' '$ echo "hello world" > 0314.txt'
    echo "hello world" > 0314.txt
    run cat 0314.txt
    run cp 李敬轩.txt 0314_copy.txt
    run mv 李敬轩.txt 0314_newname.txt
    run ls
}

permissions() {
    cd "$HOME"
    heading '04 权限管理'
    run touch demo
    for rule in 777 a-x go-w g+w a= +t u+s u+rx g+rws; do
        run chmod "$rule" demo
        run ls -l demo
        stat -c 'mode=%a' demo
    done
}

archive_and_search() {
    cd "$HOME"
    heading '05 压缩、解压和文本查找'
    run mkdir others restored
    printf 'alpha\n' > others/alpha.txt
    printf 'beta\n' > others/beta.txt
    run tar -czvf backup.tar.gz others
    run ls -l backup.tar.gz
    run tar -xzvf backup.tar.gz -C restored
    run ls -l restored/others
    run diff -r others restored/others
    printf 'archive comparison: identical\n'

    cat > textfile <<'EOF'
no, I study in njupt.
this line ends with 00
this line ends with .00
I am 25 years old.
He is 15. It is 16.00
wy is the short of my name.
EOF
    run cat textfile
    run grep '^n' textfile
    run grep '\.00$' textfile
    run grep '5\..' textfile
    run grep '^[wy]' textfile
}

as_learner() {
    # Define just the selected demonstration and the two helpers in the user's shell.
    runuser -u lab -- bash -euc "$(declare -f run heading "$1"); $1"
}

mode=${1:-all}
case "$mode" in
    all|directory|files) ;;
    *) printf 'Usage: %s [all|directory|files]\n' "$0" >&2; exit 2 ;;
esac

# This script is intended for a fresh, disposable lab container.
if [[ $(id -u) != 0 || ! -f /.dockerenv ]]; then
    printf 'Run this script as root inside a disposable Docker container.\n' >&2
    exit 1
fi
export LC_ALL=C.UTF-8
useradd --create-home --shell /bin/bash lab

if [[ "$mode" != all ]]; then
    as_learner "$mode"
    exit
fi

as_learner directory
as_learner files

heading '03 用户管理'
run runuser -u lab -- whoami
run whoami
run groupadd student
run adduser --force-badname --disabled-password --gecos '' NY0314
run usermod -g student NY0314
run su NY0314 -s /bin/bash -c 'cd ~ && touch NY0314.txt && ls -l NY0314.txt && stat -c "%U:%G" NY0314.txt'

as_learner permissions
as_learner archive_and_search
