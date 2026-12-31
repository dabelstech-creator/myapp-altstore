#!/usr/bin/env bash
# Build an unsigned iOS IPA of My App that AltStore can re-sign with your Apple
# ID, then regenerate docs/apps.json. Requires macOS with Xcode and Flutter.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VERSION="${1:-1.0.0}"
BUILD_NUMBER="${2:-1}"
OUT="$ROOT/altstore/dist"

mkdir -p "$OUT"
cd "$ROOT"
# CocoaPods/Nanaimo fails on UTF-8 BOMs in pbxproj/plist files.
python3 - <<'PY'
from pathlib import Path
root = Path('.')
for p in list(root.rglob('*.pbxproj')) + list(root.rglob('*.plist')):
    b = p.read_bytes()
    if b.startswith(b'\xef\xbb\xbf'):
        p.write_bytes(b[3:])
        print(f'stripped BOM: {p}')
PY
flutter pub get
(cd "$ROOT/ios" && pod install)
flutter build ios --release --no-codesign \
  --build-name "$VERSION" --build-number "$BUILD_NUMBER"

APP="$ROOT/build/ios/iphoneos/Runner.app"
test -d "$APP" || { echo "Missing $APP" >&2; exit 1; }

rm -rf "$OUT/Payload" "$OUT/myapp.ipa"
mkdir -p "$OUT/Payload"
cp -R "$APP" "$OUT/Payload/Runner.app"
(cd "$OUT" && zip -qry "$OUT/myapp.ipa" Payload)

IPA="$OUT/myapp.ipa"
if command -v shasum >/dev/null 2>&1; then
  SHA="$(shasum -a 256 "$IPA" | awk '{print $1}')"
else
  SHA="$(sha256sum "$IPA" | awk '{print $1}')"
fi
SIZE="$(wc -c < "$IPA" | tr -d ' ')"

python3 "$ROOT/altstore/generate_source.py" \
  --version "$VERSION" --build "$BUILD_NUMBER" --size "$SIZE" --sha256 "$SHA" \
  --out "$ROOT/docs/apps.json"

echo "IPA: $IPA ($SIZE bytes, sha256=$SHA)"
