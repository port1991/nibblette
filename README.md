# nibblette

[![CI](https://github.com/port1991/nibblette/actions/workflows/ci.yml/badge.svg)](https://github.com/port1991/nibblette/actions/workflows/ci.yml)

nibblette is an independent project by zatoshi.dev, built with the Blood programming language. It is not affiliated with or endorsed by the Blood project.

A CHIP-8 emulator written from scratch in Blood. It implements all 35 standard CHIP-8 instructions, the 64x32 display, delay and sound timers, and the 16-key keypad, with original COSMAC VIP behaviour as the default.

- **Terminal play mode**: draws the screen with Unicode half blocks and reads the keyboard in raw mode.
- **Headless mode**: runs a fixed number of cycles and dumps the screen as half blocks, ASCII art, or a PPM image, for tests and scripts.
- **Quirks**: VIP defaults (VF reset, I incremented by Fx55/Fx65, shifts use Vy, BNNN uses V0, sprite clipping, display wait, Fx0A waits for key release). `--modern` switches the first four to SCHIP-style behaviour.

![nibblette running the IBM logo in a terminal](media/terminal.png)

![Timendus chip8-test-suite results](media/test-suite.png)

![Demo GIF](media/demo.gif)

## Install

Install Blood 0.0.26:

```sh
curl -fsSL https://blood-lang.org/install.sh | sh
```

Then build:

```sh
git clone https://github.com/port1991/nibblette
cd nibblette
blood pkg fetch
blood build nibblette.main -o nibblette
```

## Run

Play the included IBM logo ROM in the terminal:

```sh
./nibblette roms/ibm-logo.ch8
```

Headless run that prints the screen after 200 cycles:

```sh
./nibblette --headless -c 200 roms/ibm-logo.ch8
```

```
                                                                
                                                                
                                                                
                                                                
            ▀▀▀▀▀▀▀▀ ▀▀▀▀▀▀▀▀▀   ▀▀▀▀▀         ▀▀▀▀▀  █ █       
            ▀▀▀▀▀▀▀▀ ▀▀▀▀▀▀▀▀▀▀▀ ▀▀▀▀▀▀       ▀▀▀▀▀▀   ▀        
              ▀▀▀▀     ▀▀▀   ▀▀▀   ▀▀▀▀▀     ▀▀▀▀▀    █▄█       
              ▀▀▀▀     ▀▀▀▀▀▀▀     ▀▀▀▀▀▀▀ ▀▀▀▀▀▀▀      █       
              ▀▀▀▀     ▀▀▀▀▀▀▀     ▀▀▀ ▀▀▀▀▀▀▀ ▀▀▀     ▄        
              ▀▀▀▀     ▀▀▀   ▀▀▀   ▀▀▀  ▀▀▀▀▀  ▀▀▀    ▄▄▄       
            ▀▀▀▀▀▀▀▀ ▀▀▀▀▀▀▀▀▀▀▀ ▀▀▀▀▀   ▀▀▀   ▀▀▀▀▀   ▀█       
            ▀▀▀▀▀▀▀▀ ▀▀▀▀▀▀▀▀▀   ▀▀▀▀▀    ▀    ▀▀▀▀▀  ▀▀▀       
                                                                
                                                                
                                                                
                                                                
```

Save the screen as an image:

```sh
./nibblette --headless -q -c 200 --ppm ibm.ppm --scale 8 roms/ibm-logo.ch8
```

### Options

```
nibblette - a CHIP-8 emulator written in Blood

Usage: nibblette [OPTIONS] ROM

Modes:
  (default)            play in the terminal: the 64x32 screen is drawn with Unicode half blocks
      --headless       run without a terminal UI, then print the screen (for tests and scripts)
  -c, --cycles N       stop after N cycles (default: headless 1000, terminal unlimited)
      --ascii          dump the screen as ASCII art (# and .) instead of half blocks
      --ppm FILE       write the screen as a binary PPM image
      --scale N        PPM pixel scale, 1-32 (default 8)
      --ips N          terminal speed in instructions per second (default 660)
      --cpf N          cycles per 60 Hz timer frame (default 11)
      --seed N         random seed for CxNN (default 0xC0FFEE)
      --poke A=V       write byte V (decimal or 0x hex) at address A before running (repeatable)
      --modern         SCHIP-style quirks: no VF reset, I unchanged by Fx55/Fx65, shifts use Vx, BxNN uses Vx
      --no-display-wait  do not limit sprite draws to one per 60 Hz frame
  -q, --quiet          headless: do not print the screen
  -h, --help           show this help
  -V, --version        show version
```

If standard input or output is not a terminal, nibblette runs headless automatically.

### Keyboard

```
PC keyboard     CHIP-8 keypad
1 2 3 4         1 2 3 C
Q W E R         4 5 6 D
A S D F         7 8 9 E
Z X C V         A 0 B F
```

Esc or Ctrl-C quits. Terminals do not report key releases, so a key counts as held for 150 ms after its last keystroke (keyboard auto-repeat keeps it held). While the sound timer is non-zero, the terminal bell rings.

## Test ROMs

Timendus' [chip8-test-suite](https://github.com/Timendus/chip8-test-suite) is licensed GPL-3.0, so it is not included here. Fetch it and run it headless:

```sh
./scripts/fetch-test-suite.sh     # downloads the ROMs into ./test-roms
./scripts/run-test-suite.sh       # writes text and PPM dumps into ./test-output
```

Results from a real run:

Corax+ opcode test (`--headless -c 20000 test-roms/3-corax+.ch8`), every opcode shows a check mark:

```
▄▄▄ ▄ ▄      ▄▄  ▄ ▄      ▄▄▄ ▄▄▄      ▄▄▄  ▄▄      ▄▄▄ ▄▄▄     
 ▀█ ▄▀▄ █▄▀   █  ▄▀▄ █▄▀  █▀█ ▄▄▀ █▄▀  █▀█ █▄▄ █▄▀  █▄  █▀  █▄▀ 
▀▀▀ ▀ ▀ ▀    ▀▀▀ ▀ ▀ ▀    ▀▀▀ ▀▀▀ ▀    ▀▀▀ ▀▀▀ ▀    ▀   ▀▀▀ ▀   
█▄█ ▀▄▀ ▄ ▄  ▀▀█ ▀▄▀ ▄ ▄  ███ ▀██ ▄ ▄  ███ ██▀ ▄ ▄  █▀▀ ███ ▄ ▄ 
  █ █ █ █▀   ██▄ █ █ █▀   █▄█ ▄▄█ █▀   █▄█ █▄▄ █▀   █▀  ▄▄▀ █▀  
▄▄▄ ▄ ▄      ▄▄▄ ▄▄▄      ▄▄▄ ▄ ▄      ▄▄▄  ▄▄      ▄▄  ▄▄▄     
▀▀▄ ▄▀▄ █▄▀  █ █ █▀  █▄▀  █▀█ ▀▀█ █▄▀  █▄  █▄▄ █▄▀  █ █  █  █▄▀ 
▀▀  ▀ ▀ ▀    ▀▀▀ ▀▀▀ ▀    ▀▀▀   ▀ ▀    ▀   ▀▀▀ ▀    ▀▀   ▀  ▀   
▀▀█ ▀▄▀ ▄ ▄  ███ █▀█ ▄ ▄  ███ ██▀ ▄ ▄  █▀▀ ██▀ ▄ ▄  █▀▀ ▀▄▀ ▄ ▄ 
 █  █ █ █▀   █▄█ █▄█ █▀   █▄█ ▄▄▀ █▀   █▀  ▄▄▀ █▀   █▄▄ █ █ █▀  
▄▄▄ ▄ ▄      ▄▄▄ ▄▄       ▄▄▄ ▄▄▄      ▄▄▄ ▄▄▄          ▄ ▄     
▀▀█ ▄▀▄ █▄▀  █▀█  █  █▄▀  █▀█  ▄▀ █▄▀  █▄   ▀█ █▄▀  █ █ ▄▀▄ █▄▀ 
▀▀  ▀ ▀ ▀    ▀▀▀ ▀▀▀ ▀    ▀▀▀  ▀  ▀    ▀   ▀▀▀ ▀     ▀  ▀ ▀ ▀   
                                                       ▄ ▄   ▄▄▄
                                                   █ █ ▀▀█    ▀█
                                                    ▀    ▀ ▀ ▀▀▀
```

Quirks test, CHIP-8 selected with `--poke 0x1FF=1` (`--headless -c 30000 --poke 0x1FF=1 test-roms/5-quirks.ch8`): VF reset on, memory on, display wait on, clipping on, shifting off, jumping off, all with check marks:

```
 ▄ ▄ ▄▄▄     ▄▄  ▄▄▄  ▄▄ ▄▄▄ ▄▄▄          ▄▄▄ ▄▄                
 █ █ █▄      █▄▀ █▀  ▀▀▄ █▀   █           █ █ █ █          █▄▀  
  ▀  ▀       ▀ ▀ ▀▀▀ ▀▀  ▀▀▀  ▀           ▀▀▀ ▀ ▀          ▀    
 ███ ██▀ ███ █▀█ █▀▄ █ █                  █▀█ █▀▄          ▄ ▄  
 █ █ █▄▄ █ █ █▄█ █▀▄  █                   █▄█ █ █          █▀   
 ▄▄  ▄▄▄  ▄▄ ▄▄      ▄ ▄  ▄  ▄▄▄ ▄▄▄      ▄▄▄ ▄▄                
 █ █  █  ▀▀▄ █▄▀     █▄█ █▄█  █   █       █ █ █ █          █▄▀  
 ▀▀  ▀▀▀ ▀▀  ▀    ▀  ▀▀▀ ▀ ▀ ▀▀▀  ▀       ▀▀▀ ▀ ▀          ▀    
 █▀▀ █   ▀█▀ █▀▄ █▀▄ ▀█▀ █▀▄ ▄▀▀          █▀█ █▀▄          ▄ ▄  
 █▄▄ █▄▄ ▄█▄ █▀  █▀  ▄█▄ █ █ ▀▄█          █▄█ █ █          █▀   
  ▄▄ ▄ ▄ ▄▄▄ ▄▄▄ ▄▄▄ ▄▄▄ ▄▄   ▄▄          ▄▄▄ ▄▄▄ ▄▄▄           
 ▀▀▄ █▀█  █  █▄   █   █  █ █ █ ▄          █ █ █▄  █▄       █▄▀  
 ▀▀  ▀ ▀ ▀▀▀ ▀    ▀  ▀▀▀ ▀ ▀  ▀▀          ▀▀▀ ▀   ▀        ▀    
  ▀█ █ █ ███ █▀▄ ▀█▀ █▀▄ ▄▀▀              █▀█ █▀▀ █▀▀      ▄ ▄  
 ▄▄▀ ▀▄█ █ █ █▀  ▄█▄ █ █ ▀▄█              █▄█ █▀  █▀       █▀   
                                                                
```

The flags test also shows check marks in every slot (see the image above). The keypad test is interactive; `--poke 0x1FF=1` opens its Ex9E screen directly.

`roms/ibm-logo.ch8` is the classic IBM logo program (132 bytes, MD5 `67dd71fb88fad5c8803f3b845539ffe9`), a decades-old demo of unknown authorship that is widely redistributed as public domain.

## Tests

```sh
blood check
blood lint
blood test
```

39 unit tests cover every opcode group, carries and borrows, VF as an operand, sprite clipping and collisions, display wait, timer countdown per frame, Fx0A press-and-release, stack errors, quirks, rendering, the keyboard map and argument parsing.

## Limits

- CHIP-8 only: no SUPER-CHIP or XO-CHIP instructions (hi-res mode, scrolling). `--modern` only changes four quirks.
- Terminal output only; there is no window or WebAssembly build.
- Key release is approximated with a 150 ms timeout, and sound uses the terminal bell.
- Linux/macOS terminals; raw mode uses `tcgetattr`/`tcsetattr`.

## Related projects

[blood8](https://github.com/THEDANIIEL/blood8) is another CHIP-8 emulator written in Blood, compiled to WebAssembly for the browser. nibblette is a separate implementation focused on the terminal and headless testing.

## License

MIT. See [LICENSE](LICENSE).
