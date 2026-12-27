# Tsidy

An emulator of the first Game Boy, written in [Tsootr](https://github.com/tsootr/bootstrap). It is the first larger program in the language, and a test for its compiler: public test programs say whether the emulator is right.

It has the processor, the memory, the timer, the interrupts, the picture, the sound, a window, the keys, the common cartridges and saved games. Two connected Game Boys and the Game Boy Color aren't planned.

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

A cartridge with a battery keeps its memory. Tsidy writes it to a file beside the cartridge, `game.sav` for `game.gb`, about a second after a change and at the end. Other emulators use the same format, also for the clock that some cartridges have. The clock goes on while Tsidy isn't running.

| Cartridge | |
|---|---|
| without a chip, MBC1, MBC2, MBC5 | all sizes. A cartridge that rumbles doesn't rumble |
| MBC3 | with its clock |

Tsidy always does the same with the same keys, so a list of keys is a recording of a whole game:

```console
$ target/debug/tsidy play game.gb --record keys.txt    # writes the keys at the end
$ target/debug/tsidy play game.gb --replay keys.txt    # presses them again; then it's your turn
```

A recorded game starts without its saved memory, and isn't saved.

## What the public tests say

| Tests | Passed |
|---|---|
| [SingleStepTests](https://github.com/SingleStepTests/sm83): each instruction, with every access to the memory | 500,000 of 500,000 |
| Blargg: `cpu_instrs`, `instr_timing`, `mem_timing`, `halt_bug` | all |
| Blargg: `dmg_sound` | 12 of 12 |
| [dmg-acid2](https://github.com/mattcurrie/dmg-acid2): a picture that needs every feature of the screen | equal in every point |
| [Mooneye](https://github.com/Gekkio/mooneye-test-suite), `acceptance` | 65 of 75. Nine of the others are for other models, and one needs the start of the cable's clock |
| Mooneye, `emulator-only`: the chips MBC1, MBC2 and MBC5 | 28 of 28 |

The free game [Tobu Tobu Girl](tests/tobu) is played from start to end: `tools/whole-game.sh`.

A compiled Tsidy runs more than five times as fast as a Game Boy.

## How it is built

- `src/cpu`: the processor. It is connected to a `Bus`, and each call of the bus takes one cycle. So the instructions have the right length without a table, and the tests can use a bus of their own.
- `src/machine`: everything else. `Parts` is the bus of the Game Boy.
- `src/screen`: the picture. It draws a line at once, when the Game Boy begins to draw it. So a program that changes colours in the middle of a line looks different.
- `src/sound`: the four sound channels. The machine gives 65,536 samples in a second.
- `src/verdict`: runs a test program and says how it went.
- `src/recording.tsr`: the keys of a whole game.
- `src/steps`: the program `single-steps`.
- `src/play.tsr`: the window, the keys, the speaker, the saved game and the speed: 59.7 pictures in a second. It hurries or waits a little, so that the sound neither breaks off nor comes late.

The machine uses no capability: the same cartridge and the same keys always give the same result.

There are no games here, and no start program of Nintendo. `tests/acid2` has the test picture `dmg-acid2` by Matt Currie, with its [MIT licence](tests/acid2/LICENSE). The other test programs aren't in this repository.

## Licence

MIT or Apache-2.0, as you like.
