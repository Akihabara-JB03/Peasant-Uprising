@echo off
zig build -Dtarget=x86_64-linux-musl
cp zig-out/bin/Network Network
pause