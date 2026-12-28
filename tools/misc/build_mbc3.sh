#!/bin/bash
# 2 MiB MBC3 variant (both games) for MBC3 flash carts such as the ChisCart MBCX.
# Usage: build_mbc3.sh [lang|""] [outname]
# With a lang, runs the fr/*.py generators of ZeldaOracleCombinedFR (parent directory) first.
# Only en fits (128 of 128 banks); the texts of fr, de, es and it need 6 to 9 banks more.
# 2 MiB has no room for the tight letters (OPT_TIGHT_TEXT is off and its font/texts
# are not included); FR_Extras is placed in the free tail of the $42 data bank.
# The rom goes to out/ of the parent directory. PYTHON and JOBS can be set.
set -e
DISASM="$(cd "$(dirname "$0")/../.." && pwd)"
ROOT="$(dirname "$DISASM")"
PYTHON="${PYTHON:-$(command -v python3 || command -v python)}"
JOBS="${JOBS:-8}"
export PATH="$ROOT/tools-build/wla-dx-9/build/binaries:$PATH" PYTHONIOENCODING=utf-8
cd "$ROOT"
mkdir -p out
if [ -n "$1" ]; then
  for s in make_fr_text import_fr_gfx; do "$PYTHON" fr/$s.py --lang="$1" >/dev/null; done
  "$PYTHON" fr/patch_newgame_menu.py --lang="$1" >/dev/null
  for s in make_secret_names make_completion; do "$PYTHON" fr/$s.py --lang="$1" >/dev/null; done
fi
cd "$DISASM"
VANILLA=$(grep -q 'BUILD_VANILLA = true' Makefile && echo v || echo e)
D() { echo "build_$1_${VANILLA}_mbc3"; }
for g in ages:AGES seasons:SEASONS; do
  n=${g%%:*}; rm -f build; mkdir -p $(D $n)/data; ln -s $(D $n) build
  env ROM_${g##*:}=1 CART_MBC3=1 make --no-print-directory -j"$JOBS" PYTHON="$PYTHON" cartgfxfiles | grep -v '^Copying\|^Compressing' || true
done
"$PYTHON" tools/build/makeCartGfx.py $(D ages) $(D seasons)
for g in ages:AGES seasons:SEASONS; do
  n=${g%%:*}
  rm -f build; ln -s $(D $n) build
  echo "===== $n (CART_MBC3) ====="
  rm -f build/$n.o
  env ROM_${g##*:}=1 CART_MBC3=1 make --no-print-directory -j"$JOBS" PYTHON="$PYTHON" "$n.gbc"
  cp $n.sym $n.mbc3.sym
  cp $n.gbc $(D $n)/$n.gbc
done
"$PYTHON" tools/build/packCart2MiB.py ages.gbc seasons.gbc ages.mbc3.sym "$ROOT/out/${2:-combined_mbc3.gbc}"
