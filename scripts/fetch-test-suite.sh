#!/bin/sh
# Downloads Timendus' chip8-test-suite (GPL-3.0) into ./test-roms for local testing.
# The ROMs are not vendored in this repository.
set -eu
dir="${1:-test-roms}"
mkdir -p "$dir"
base="https://raw.githubusercontent.com/Timendus/chip8-test-suite/ab58fc1ff757972f7822249830ef59eab135cc85/bin"
for rom in 1-chip8-logo 2-ibm-logo 3-corax+ 4-flags 5-quirks 6-keypad 7-beep; do
    curl -fsSL "$base/$rom.ch8" -o "$dir/$rom.ch8"
done
echo "Test ROMs saved in $dir (chip8-test-suite, GPL-3.0, (c) Timendus and contributors)"
