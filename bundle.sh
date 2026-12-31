#!/bin/sh
# Builds dist/Bloodlens.app, signed for this Mac only.
set -eu
cd "$(dirname "$0")"
app=dist/Bloodlens.app/Contents
# A new file each time, so a copy that is running keeps its own.
rm -rf dist/Bloodlens.app
mkdir -p "$app/MacOS"
blood build --release -o "$app/MacOS/Bloodlens"
cat > "$app/Info.plist" <<'P'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Bloodlens</string>
<key>CFBundleIdentifier</key><string>local.bloodlens</string>
<key>CFBundleExecutable</key><string>Bloodlens</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>0.1.0</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
P
codesign --force --sign - dist/Bloodlens.app
echo "Built dist/Bloodlens.app"
