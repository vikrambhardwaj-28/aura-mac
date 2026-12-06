#!/bin/bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$DIR/.." && pwd)"
OUT="$ROOT/build"
APP="$OUT/Aura Music.app"
DMG="$OUT/AuraMusic.dmg"

echo "==> Building Aura Music.app"
rm -rf "$APP" "$DMG"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"

swiftc -O "$DIR/main.swift" \
  -o "$APP/Contents/MacOS/AuraMusic" \
  -framework Cocoa -framework WebKit

cp "$DIR/Info.plist" "$APP/Contents/Info.plist"
cp "$DIR/Resources/index.html" "$APP/Contents/Resources/index.html"

echo "==> Creating DMG"
hdiutil create -volname "Aura Music" -srcfolder "$APP" -ov -format UDZO "$DMG"
echo "DMG ready: $DMG"
