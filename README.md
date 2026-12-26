# Tsidy

An emulator of the first Game Boy, written in [Tsootr](https://github.com/tsootr/bootstrap). It is the first larger program in the language, and a test for its compiler: public test programs say whether the emulator is right.

It isn't finished. It has the processor, the memory, the timer, the interrupts and simple cartridges. The picture, a window and the sound come next.

## Try it

It needs the compiler from [tsootr/bootstrap](https://github.com/tsootr/bootstrap).

```console
$ tsootr test                                  # Tsidy's own tests
$ tools/foreign.sh                             # downloads the public test programs
$ tsootr build
$ target/debug/tsidy check foreign/blargg      # runs test programs
$ target/debug/single-steps                    # 500,000 tests of single instructions
```

## What the public tests say

| Tests | Passed |
|---|---|
| [SingleStepTests](https://github.com/SingleStepTests/sm83): each instruction, with every access to the memory | 500,000 of 500,000 |
| Blargg: `cpu_instrs`, `instr_timing`, `mem_timing`, `halt_bug` | all but `halt_bug`, which writes its result only to the screen |
| [Mooneye](https://github.com/Gekkio/mooneye-test-suite), `acceptance` | 51 of 75. The others need the picture or the sound, a larger cartridge or the start of the cable's clock, or are for other models |

A compiled Tsidy runs over five times as fast as a Game Boy.

## How it is built

- `src/cpu`: the processor. It is connected to a `Bus`, and each call of the bus takes one cycle. So the instructions have the right length without a table, and the tests can use a bus of their own.
- `src/machine`: everything else. `Parts` is the bus of the Game Boy.
- `src/verdict`: runs a test program and says how it went.
- `src/steps`: the program `single-steps`.

The machine uses no capability: the same cartridge and the same keys always give the same result.

There are no games here, and no start program of Nintendo. The test programs of others aren't in this repository.

## Licence

MIT or Apache-2.0, as you like.
