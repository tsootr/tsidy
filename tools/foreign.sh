#!/usr/bin/env bash
# Downloads the public test programs into foreign/, which git ignores.
#
#   sm83      a thousand tests for each instruction (MIT)
#   mooneye   test programs for exact timing (MIT)
#   blargg    test programs without a licence: never put them in a repository

set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p foreign/sm83 foreign/mooneye foreign/blargg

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
