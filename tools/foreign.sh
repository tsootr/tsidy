#!/usr/bin/env bash
# Downloads the public test programs into foreign/, which git ignores.
#
#   sm83      a thousand tests for each instruction (MIT)
#   mooneye   test programs for exact timing (MIT)
#   blargg    test programs without a licence: never put them in a repository
#   tobu      the game Tobu Tobu Girl by Tangram Games (code MIT; pictures, texts
#             and music CC BY 4.0)

set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p foreign/sm83 foreign/mooneye foreign/blargg foreign/blargg-sound foreign/tobu

mooneye=mts-20260714-0944-31510e1
blargg=https://raw.githubusercontent.com/retrio/gb-test-roms/master

echo "sm83"
curl -fsSL https://codeload.github.com/SingleStepTests/sm83/tar.gz/refs/heads/main |
    tar xz -C foreign/sm83 --strip-components=1

echo "mooneye"
curl -fsSL "https://gekkio.fi/files/mooneye-test-suite/$mooneye/$mooneye.tar.gz" |
    tar xz -C foreign/mooneye --strip-components=1

echo "blargg"
for file in cpu_instrs/cpu_instrs instr_timing/instr_timing mem_timing/mem_timing halt_bug; do
    curl -fsSL "$blargg/$file.gb" -o "foreign/blargg/$(basename "$file").gb"
done

echo "blargg-sound"
for test in \
    "01-registers" \
    "02-len ctr" \
    "03-trigger" \
    "04-sweep" \
    "05-sweep details" \
    "06-overflow on trigger" \
    "07-len sweep period sync" \
    "08-len ctr during power" \
    "09-wave read while on" \
    "10-wave trigger while on" \
    "11-regs after power" \
    "12-wave write while on"; do
    curl -fsSL "$blargg/dmg_sound/rom_singles/${test// /%20}.gb" -o "foreign/blargg-sound/$test.gb"
done

echo "tobu"
curl -fsSL https://raw.githubusercontent.com/gbdev/database/master/entries/tobutobugirl/tobu.gb \
    -o foreign/tobu/tobu.gb
