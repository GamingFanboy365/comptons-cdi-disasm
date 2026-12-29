#!/bin/sh
# Runs the parts that emulators normally hide: closing from HOME with the screen taken away, no disc, no DSP firmware.
#   3ds/test/hardware_paths.sh azahar_libretro.so disc.bin
# Needs DEVKITARM, gcc, and the libretro core from https://github.com/azahar-emu/azahar/releases
set -e
core=$(realpath "$1") disc=$(realpath "$2"); cd "$(dirname "$0")/.."
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
gcc -O1 -o "$work/azahar" test/azahar.c -ldl
make clean >/dev/null; make HWTEST=1 >/dev/null; mv comptons.3dsx "$work/hw.3dsx"; make clean >/dev/null
for t in home nodisc; do mkdir -p "$work/$t/Azahar/sdmc/3ds/comptons"; done
ln -s "$disc" "$work/home/Azahar/sdmc/3ds/comptons/disc.bin"
printf 'wait 1500\n' | "$work/azahar" "$core" "$work/hw.3dsx" "$work/home" >/dev/null 2>&1 &
printf 'wait 200\nkey 3\nwait 60\n' | "$work/azahar" "$core" "$work/hw.3dsx" "$work/nodisc" >/dev/null 2>&1 &
wait
fail=0
for t in home nodisc; do
    log="$work/$t/Azahar/sdmc/3ds/comptons/trace.txt"
    if grep -q " done" "$log" && ! grep -q HANG "$log"; then echo "$t: ok"; else echo "$t: FAILED"; cat "$log"; fail=1; fi
done
grep -q "closing from HOME" "$work/home/Azahar/sdmc/3ds/comptons/trace.txt" || { echo "home: never got there"; fail=1; }
exit $fail
