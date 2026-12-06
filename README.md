# Aura Music for Mac

Frosted, transparent black-glass player. Native window is a small Swift app. The UI ships inside the app as `macos/Resources/index.html`.

## Download DMG

After the **Build macOS DMG** action finishes (about 2 minutes after a push to `main`):

**[Download AuraMusic.dmg](https://github.com/vikrambhardwaj-28/aura-mac/releases/latest)**

Or open the repo → **Releases** → **Aura Music 1.0.0** → `AuraMusic.dmg`.

The build is not Apple-notarized. First open: right-click the app → **Open**.

## Build on your Mac

```bash
bash macos/build_dmg.sh
open build/AuraMusic.dmg
```

Needs Xcode command line tools (`swiftc`, `hdiutil`).
