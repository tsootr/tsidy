# A game from start to end

`keys.txt` holds the keys for the game [Tobu Tobu Girl](https://github.com/SimonLarsen/tobutobugirl) by Tangram Games, from the first logo to the ending, which comes after the third level. The bonus level that opens then isn't in it. A small program found them: it tried random keys on copies of the machine, and went back when the player died.

The game isn't in this repository; `tools/foreign.sh` downloads it. Its code has the MIT licence, and its pictures, texts and music have the licence CC BY 4.0.

```console
$ tools/whole-game.sh                                                   # checks the ending
$ target/debug/tsidy play foreign/tobu/tobu.gb --replay tests/tobu/keys.txt   # shows it all
```
