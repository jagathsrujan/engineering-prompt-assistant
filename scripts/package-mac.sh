#!/bin/bash
# Create an ad-hoc signed app for this Mac. No installation or permission changes.
set -euo pipefail
cd "$(dirname "$0")/.."
swift build -c release --product PromptBench
bin="$(swift build -c release --show-bin-path)"
out="$PWD/.build/local"
mkdir -p "$out"
stage="$(mktemp -d "$out/stage.XXXXXX")"
trap 'rm -rf "$stage"' EXIT
app="$stage/Prompt Bench.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp "$bin/PromptBench" "$app/Contents/MacOS/"
cp -R "$bin/EngineeringPromptAssistant_PromptCore.bundle" "$app/Contents/Resources/"
cat > "$app/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleIdentifier</key><string>com.github.jagathsrujan.PromptBench</string>
<key>CFBundleExecutable</key><string>PromptBench</string>
<key>CFBundleName</key><string>Prompt Bench</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>0.1.0</string>
<key>CFBundleVersion</key><string>1</string>
<key>LSMinimumSystemVersion</key><string>13.0</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST
plutil -lint "$app/Contents/Info.plist"
codesign --force --sign - "$app"
codesign --verify --strict "$app"
"$app/Contents/MacOS/PromptBench" --check-resources
rm -rf "$out/Prompt Bench.app"
mv "$app" "$out/"
echo "Built $out/Prompt Bench.app"
