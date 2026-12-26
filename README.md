# Tsidy

An emulator of the first Game Boy, written in [Tsootr](https://github.com/tsootr/bootstrap). It is the first larger program in the language, and a test for its compiler: public test programs say whether the emulator is right.

It isn't finished. It has the processor, the memory, the timer, the interrupts, the picture, a window, the keys and simple cartridges. The sound and larger cartridges come next.

## Try it

It needs the compiler from [tsootr/bootstrap](https://github.com/tsootr/bootstrap), the package `sdl` in a folder beside this one, and the C library [SDL3](https://libsdl.org).

```console
$ tsootr test                                  # Tsidy's own tests
$ tools/foreign.sh                             # downloads the public test programs
$ tsootr build
$ target/debug/tsidy play game.gb              # plays a cartridge in a window
$ target/debug/tsidy check foreign/blargg      # runs test programs
$ target/debug/tsidy picture game.gb out.pgm   # writes a picture after 60 pictures
$ target/debug/single-steps                    # 500,000 tests of single instructions
```

| Game Boy | Keyboard |
|---|---|
| directions | arrows |
| A, B | X, Z |
| Start, Select | Enter, Backspace |
| | Escape ends the game |

## What the public tests say

| Tests | Passed |
|---|---|
| [SingleStepTests](https://github.com/SingleStepTests/sm83): each instruction, with every access to the memory | 500,000 of 500,000 |
| Blargg: `cpu_instrs`, `instr_timing`, `mem_timing`, `halt_bug` | all |
| [dmg-acid2](https://github.com/mattcurrie/dmg-acid2): a picture that needs every feature of the screen | equal in every point |
| [Mooneye](https://github.com/Gekkio/mooneye-test-suite), `acceptance` | 63 of 75, with all 12 for the screen. The others need the sound, a larger cartridge or the start of the cable's clock, or are for other models |

A compiled Tsidy runs almost five times as fast as a Game Boy.

## How it is built

- `src/cpu`: the processor. It is connected to a `Bus`, and each call of the bus takes one cycle. So the instructions have the right length without a table, and the tests can use a bus of their own.
- `src/machine`: everything else. `Parts` is the bus of the Game Boy.
- `src/screen`: the picture. It draws a line at once, when the Game Boy begins to draw it. So a program that changes colours in the middle of a line looks different.
- `src/verdict`: runs a test program and says how it went.
- `src/steps`: the program `single-steps`.
- `src/play.tsr`: the window, the keys and the speed: 59.7 pictures in a second.

The machine uses no capability: the same cartridge and the same keys always give the same result.

There are no games here, and no start program of Nintendo. `tests/acid2` has the test picture `dmg-acid2` by Matt Currie, with its [MIT licence](tests/acid2/LICENSE). The other test programs aren't in this repository.

## Licence

MIT or Apache-2.0, as you like.
