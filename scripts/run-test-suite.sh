#!/bin/sh
# Runs the headless test-suite ROMs and writes screen dumps (text + PPM) to ./test-output.
set -eu
roms="${1:-test-roms}"
out="${2:-test-output}"
emu="${NIBBLETTE:-./nibblette}"
mkdir -p "$out"
run() {
    name="$1"; shift
    "$emu" --headless "$@" "$roms/$name.ch8" > "$out/$name.txt"
    "$emu" --headless -q "$@" --ppm "$out/$name.ppm" "$roms/$name.ch8"
    echo "== $name"
    cat "$out/$name.txt"
}
run 1-chip8-logo -c 39
run 2-ibm-logo -c 200
run 3-corax+ -c 20000
run 4-flags -c 20000
run 5-quirks -c 30000 --poke 0x1FF=1
run 6-keypad -c 3000 --poke 0x1FF=1
run 7-beep -c 1500
