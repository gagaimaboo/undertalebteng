#!/bin/bash
# Builds the xdelta release from a DELTARUNE install: dist/DT_Even_Stronger_xdelta.zip holds
#   chapter2_windows/even_stronger.xdelta   the patch for Chapter 2's data.win
#   chapter2_windows/even_stronger/         music and art the mod loads at run time (it goes next to data.win)
#   README.txt                              how to apply it, and the exact data.win it applies to (MD5)
# Everything borrowed from Chapters 1/3/4/5 is already inside the patched data.win, so players don't need
# those chapters installed. An xdelta only fits the exact data.win it was made from: one DELTARUNE version.
#   ./make_xdelta.sh <DELTARUNE folder> [out.zip]
#   DELTAPATCHER=<DeltaPatcher.exe or its folder> ./make_xdelta.sh ...   also puts Delta Patcher in the zip
# Needs a dev build of the patcher (./build.sh), xdelta3, and a CLEAN chapter2_windows/data.win (or its
# data.win.even_stronger_backup).
set -e
cd "$(dirname "$0")"
DR="$(cd "$1" && pwd)"; OUT="${2:-dist/DT_Even_Stronger_xdelta.zip}"
SRC="$DR/chapter2_windows/data.win"
[ -f "$DR/chapter2_windows/data.win.even_stronger_backup" ] && SRC="$DR/chapter2_windows/data.win.even_stronger_backup"
STAGE=$(mktemp -d); D="$STAGE/DT_Even_Stronger"; mkdir -p "$D/chapter2_windows/even_stronger" "$STAGE/build"
patcher/bin/Release/net10.0/EvenStrongerPatcher "$SRC" --mod . --out "$STAGE/build/data.win" --no-pause --assets-from "$DR"
# djw secondary compression: every xdelta3 build (Delta Patcher's too) can read it; no app header (file names)
xdelta3 -e -9 -S djw -A -f -s "$SRC" "$STAGE/build/data.win" "$D/chapter2_windows/even_stronger.xdelta"
# the patch has to rebuild exactly what the patcher made
xdelta3 -d -f -s "$SRC" "$D/chapter2_windows/even_stronger.xdelta" "$STAGE/check.win"
cmp -s "$STAGE/check.win" "$STAGE/build/data.win" || { echo "the xdelta doesn't reproduce the patched data.win"; exit 1; }
cp "$STAGE/build/even_stronger/"* "$D/chapter2_windows/even_stronger/"
if [ -n "$DELTAPATCHER" ]; then
  if [ -d "$DELTAPATCHER" ]; then cp -r "$DELTAPATCHER" "$D/DeltaPatcher"; else mkdir -p "$D/DeltaPatcher"; cp "$DELTAPATCHER" "$D/DeltaPatcher/"; fi
fi
VER=$(grep -oE 'EsVersion = "[^"]+"' patcher/Program.cs | grep -oE '[0-9.]+')
SRCMD5=$(md5sum "$SRC" | cut -d' ' -f1)
OUTMD5=$(md5sum "$STAGE/build/data.win" | cut -d' ' -f1)
sed -e "s/@VERSION@/$VER/g" -e "s/@SRCMD5@/$SRCMD5/g" -e "s/@OUTMD5@/$OUTMD5/g" xdelta_README.txt > "$D/README.txt"
mkdir -p "$(dirname "$OUT")"; rm -f "$OUT"
(cd "$STAGE" && zip -qr -9 - DT_Even_Stronger) > "$OUT"
rm -rf "$STAGE"; ls -la "$OUT"
echo "applies to data.win MD5 $SRCMD5 -> $OUTMD5"
