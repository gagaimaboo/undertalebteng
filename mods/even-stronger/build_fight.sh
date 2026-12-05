#!/bin/bash
# Builds the Susie & Ralsei fight test (fight_sr/) as its own patcher exe and standalone zip.
#   ./build_fight.sh <DELTARUNE folder>
# -> dist/fight/SusieRalseiFightTest.exe  (patches a clean Chapter 2 so it boots straight into the fight)
# -> dist/fight/SR_Fight_Test.zip         (unzip anywhere, run DELTARUNE.exe; saves go to their own folder)
set -e
cd "$(dirname "$0")"
DR="$(cd "$1" && pwd)"
export PATH=$PATH:$HOME/.dotnet
mkdir -p dist/fight
for i in 1 2 3; do
  if dotnet publish patcher/EvenStronger.csproj -c Release -r win-x64 --self-contained true \
      -p:ModRoot=../fight_sr -p:PatcherName=SusieRalseiFightTest \
      -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true \
      -p:EnableCompressionInSingleFile=true -p:DebugType=none -o dist/fight/pub > /tmp/fightpub.log 2>&1; then break; fi
  sleep 2
done
grep -q "error" /tmp/fightpub.log && { grep error /tmp/fightpub.log | head; exit 1; }
cp dist/fight/pub/SusieRalseiFightTest.exe dist/fight/
rm -rf dist/fight/pub
# the standalone zip
STAGE=$(mktemp -d); D="$STAGE/SR_Fight_Test"; mkdir -p "$D/mus"
cp "$DR/DELTARUNE.exe" "$D/"
cp "$DR/chapter2_windows/audiogroup1.dat" "$DR/chapter2_windows/options.ini" "$D/"
cp -r "$DR/chapter2_windows/lang" "$D/"
cp "$DR/chapter2_windows/"*.ogg "$D/"
SRC="$DR/chapter2_windows/data.win"
[ -f "$DR/chapter2_windows/data.win.even_stronger_backup" ] && SRC="$DR/chapter2_windows/data.win.even_stronger_backup"
dotnet patcher/bin/Release/net10.0/EvenStrongerPatcher.dll "$SRC" --mod fight_sr --out "$D/data.win" --own-saves --no-pause --assets-from "$DR"
for f in $(strings -n 5 "$D/data.win" | grep -oE '^[A-Za-z0-9_-]+\.ogg$' | sort -u); do
  [ -f "$DR/mus/$f" ] && cp "$DR/mus/$f" "$D/mus/"
done
cat > "$D/README.txt" <<'TXT'
Susie & Ralsei - Even Stronger fight test

Run DELTARUNE.exe. It goes straight to a menu:
  Start at   - which attack the fight starts from (1-19)
  Route      - Normal, or "Who do you think you are." (the harder fight)
  START
Arrows choose, Z starts. Dying (or winning) brings you back to the menu.
Saves go to %LOCALAPPDATA%\DELTARUNE_SR_FIGHT, your real DELTARUNE is untouched.
TXT
rm -f dist/fight/SR_Fight_Test.zip
(cd "$STAGE" && zip -qr -9 - SR_Fight_Test) > dist/fight/SR_Fight_Test.zip
rm -rf "$STAGE"; ls -la dist/fight
