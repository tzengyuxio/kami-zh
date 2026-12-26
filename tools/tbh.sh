#!/usr/bin/env bash
# Build the players' patcher with tbh-patcher (recipe: tbh/kami-zh.json).
#
#   tools/tbh.sh          build the game files, pack build/kami-zh.tbh, check it
#   tools/tbh.sh apps     the same, then the four patchers into build/
#
# Needs game/KAMI, posts/header.png, uv and ../tbh-patcher (or TBH_PATCHER);
# `apps` also needs what tbh-patcher's app/README.md lists. Like release.sh,
# it builds in a temporary copy, so build/KAMI is left alone.
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
patcher=${TBH_PATCHER:-$root/../tbh-patcher}
tbh() { (cd "$patcher" && uv run python -I -m tbh "$@"); }

work=$(mktemp -d -t kami-tbh)
trap 'command rm -rf "$work"' EXIT
mkdir -p "$work/game"
cp -R "$root/tools" "$root/translation" "$work/"
cp -R "$root/game/KAMI" "$work/game/"
(cd "$work" && SKIP_OPENING=0 python3 tools/install.py >/dev/null)

out=$root/build/tbh
command rm -rf "$out"
mkdir -p "$out"
cp -R "$work/build/KAMI" "$out/"
python3 "$root/tools/floppy.py" "$out/floppy.img"

tbh pack "$root/tbh/kami-zh.json" -o "$root/build/kami-zh.tbh"
tbh check "$root/build/kami-zh.tbh" kami "$root/game/KAMI"

if [ "${1:-}" = apps ]; then
  for platform in windows macos; do
    tbh app "$root/build/kami-zh.tbh" --platform "$platform"
    tbh app "$root/build/kami-zh.tbh" --platform "$platform" --lite
  done
fi
