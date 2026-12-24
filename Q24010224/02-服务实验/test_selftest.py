"""Offline tests for the checker. The clients run against stub responses only."""
import os
from pathlib import Path
import subprocess
import tempfile
import sys

script = Path(__file__).with_name("selftest.sh").resolve()
with tempfile.TemporaryDirectory() as directory:
    def stub(name, code):
        path = Path(directory, name)
        path.write_text('#!/bin/sh\n' + code)
        path.chmod(0o700)

    stub("systemctl", 'test "$3" != "$DOWN"\n')
    stub("curl", """printf '%s\\n%s' "$PAGE" "$STATUS"\n""")
    stub("timeout", """shift
if [ "$1" = bash ]; then printf '%s\\n' "$BANNER"; exit 0; fi
exec "$PYTHON" -I -c '
import io, os, socket, sys
class Client:
    def __enter__(self): return self
    def __exit__(self,*args): pass
    def connect(self, address): assert address == "/run/mysqld/mysqld.sock"
    def settimeout(self, seconds): pass
    def sendall(self, data): assert data == b"PING\\r\\n"
    def makefile(self, mode):
        if self.mysql: return io.BytesIO(bytes.fromhex(os.environ["MYSQL"]))
        return io.BytesIO(os.environ["REDIS"].encode())
    def __init__(self, family=None): self.mysql = family == socket.AF_UNIX
socket.socket = Client
socket.create_connection = lambda addr,timeout: Client()
exec(sys.stdin.read())
'
""")
    defaults = dict(PATH=directory, PYTHON=sys.executable, BANNER="SSH-2.0-test",
                    PAGE="hello, njupt", STATUS="200", MYSQL="500000000a",
                    REDIS="-NOAUTH Authentication required.", DOWN="")
    def run(args, expected, **changes):
        result = subprocess.run(["/bin/bash", str(script), *args], env={**defaults, **changes},
                                capture_output=True, text=True, timeout=10)
        if result.returncode != expected:
            raise AssertionError((args, changes, result.stdout, result.stderr))
        return result.stdout
    assert run([], 0).count("PASS") == 4
    assert run(["all"], 1, DOWN="nginx.service").count("PASS") == 3
    run(["ssh"], 0, DOWN="ssh.service")
    run(["ssh"], 1, BANNER="wrong")
    run(["redis"], 1, REDIS="+PONG")
    run(["mysql"], 1, MYSQL="50000000ff")
    run(["mysql"], 1, MYSQL="50")
    run(["nginx"], 1, STATUS="404")
    run(["nginx"], 1, PAGE="default page")
    run(["unknown"], 2)
    run(["all", "extra"], 2)
    print("PASS 11 offline scenarios")
