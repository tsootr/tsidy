#!/usr/bin/env bash
# Plays Tobu Tobu Girl from start to end without a window, and compares a
# picture of the ending with the one a person has looked at. Needs a built
# Tsidy, and the game from tools/foreign.sh.

set -euo pipefail
cd "$(dirname "$0")/.."
game=foreign/tobu/tobu.gb
wanted=ae852cb6d176140a325b7194108c0283da6196882a251abdd6f74d9eae3b161c
out=$(mktemp)
trap 'rm -f "$out"' EXIT

[ -f "$game" ] || { echo "skipped: $game isn't there; tools/foreign.sh downloads it"; exit 0; }
target/debug/tsidy picture "$game" "$out" --replay tests/tobu/keys.txt --pictures 1400
found=$(sha256sum "$out" | cut -d' ' -f1)
[ "$found" = "$wanted" ] || { echo "FAILED: the last picture isn't the ending"; exit 1; }
echo "passed: the whole game, to its ending"
