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
chmod +x "$APP/Contents/MacOS/AuraMusic"

echo "==> Ad-hoc signing"
codesign --force --deep --sign - "$APP"
codesign --verify --verbose=2 "$APP"

echo "==> Creating DMG"
hdiutil create -volname "Aura Music" -srcfolder "$APP" -ov -format UDZO "$DMG"
codesign --force --sign - "$DMG" || true
echo "DMG ready: $DMG"
ls -lh "$DMG"
