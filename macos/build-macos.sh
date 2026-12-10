#!/usr/bin/env bash
# Cross-builds vspcplay for macOS (Intel x86_64, macOS 10.13 or newer) and
# packages a ready-to-run release zip with the official SDL2 framework bundled.
#
# Runs on Linux or macOS. Requirements:
#   - zig (or: pip install ziglang)
#   - curl, zip
#   - 7z (Linux) or hdiutil (macOS) to unpack the SDL2 disk image
#
# Usage: macos/build-macos.sh        (from anywhere inside the repository)
# Result: vspcplay-<version>-x86_64.zip in the repository root

set -euo pipefail

SDL_VERSION="${SDL_VERSION:-2.32.10}"
TARGET="${TARGET:-x86_64-macos.10.13}"

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

VERSION_STR="$(sed -n 's/^VERSION_STR := //p' shared.mk)"
PKG_VERSION="${PKG_VERSION:-${VERSION_STR}-macos2}"
WORK="$ROOT/build-macos"
DIST_NAME="vspcplay-${PKG_VERSION}"
DIST="$WORK/$DIST_NAME"
ZIP="$ROOT/${DIST_NAME}-x86_64.zip"

if command -v zig >/dev/null 2>&1; then ZIG=(zig); else ZIG=(python3 -m ziglang); fi

rm -rf "$WORK" "$ZIP"
mkdir -p "$WORK/obj" "$WORK/sdl" "$WORK/inc" "$DIST"

echo "== Fetching SDL ${SDL_VERSION} framework"
curl -fsSL -o "$WORK/SDL2.dmg" \
  "https://github.com/libsdl-org/SDL/releases/download/release-${SDL_VERSION}/SDL2-${SDL_VERSION}.dmg"
if command -v hdiutil >/dev/null 2>&1; then
  MNT="$(mktemp -d)"
  hdiutil attach -nobrowse -readonly -mountpoint "$MNT" "$WORK/SDL2.dmg" >/dev/null
  cp -R "$MNT/SDL2.framework" "$MNT/License.txt" "$WORK/sdl/"
  hdiutil detach "$MNT" >/dev/null
else
  7z x -y -o"$WORK/dmg" "$WORK/SDL2.dmg" >/dev/null
  cp -R "$WORK/dmg/SDL2/SDL2.framework" "$WORK/dmg/SDL2/License.txt" "$WORK/sdl/"
fi
FW="$WORK/sdl"
# The framework headers include <SDL2/...>, vspcplay includes "SDL.h": provide both.
ln -sfn "$FW/SDL2.framework/Versions/A/Headers" "$WORK/inc/SDL2"

echo "== Compiling for ${TARGET}"
CFLAGS=(-target "$TARGET" -O2 -w -I"$WORK/inc" -I"$WORK/inc/SDL2"
        "-ffile-prefix-map=$ROOT=." "-DVERSION_STR=\"$VERSION_STR\"")
for f in *.c;   do "${ZIG[@]}" cc  "${CFLAGS[@]}" -c "$f" -o "$WORK/obj/${f%.c}.o";   done
for f in *.cpp; do "${ZIG[@]}" c++ "${CFLAGS[@]}" -c "$f" -o "$WORK/obj/${f%.cpp}.o"; done

echo "== Linking"
# SDL2.framework is placed next to the executable and found via @executable_path.
"${ZIG[@]}" c++ -target "$TARGET" "$WORK"/obj/*.o -o "$DIST/vspcplay" \
  -F"$FW" -framework SDL2 -Wl,-rpath,@executable_path -s

echo "== Packaging"
cp -R "$FW/SDL2.framework" "$DIST/"
cp macos/play-all.command macos/README.txt "$DIST/"
cp "$FW/License.txt" "$DIST/LICENSE-SDL2.txt"
cp COPYING "$DIST/LICENSE-GPL-2.0.txt"
cp LICENSE-Snes9x.txt "$DIST/"
chmod 755 "$DIST/vspcplay" "$DIST/play-all.command"
(cd "$WORK" && zip -qry -X "$ZIP" "$DIST_NAME")

echo "== Done: $(basename "$ZIP")"
