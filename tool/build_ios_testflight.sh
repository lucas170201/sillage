#!/usr/bin/env bash
# Build a release IPA for TestFlight upload. Run on macOS with Xcode + Flutter.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "This script must run on a Mac with Xcode." >&2
  exit 1
fi

command -v flutter >/dev/null || { echo "Install Flutter first." >&2; exit 1; }
command -v xcodebuild >/dev/null || { echo "Install Xcode from the App Store." >&2; exit 1; }

echo "==> Flutter deps"
flutter pub get
dart run build_runner build || true

echo "==> CocoaPods"
(
  cd ios
  pod install
)

BUILD_NAME="${BUILD_NAME:-0.1.0}"
BUILD_NUMBER="${BUILD_NUMBER:-$(date +%y%m%d%H%M)}"

echo "==> Building IPA (build $BUILD_NAME+$BUILD_NUMBER)"
echo "    Tip on 8 GB RAM: quit Chrome/Slack/Xcode Simulator first."

flutter build ipa \
  --release \
  --build-name="$BUILD_NAME" \
  --build-number="$BUILD_NUMBER" \
  --export-options-plist=ios/ExportOptions.plist

echo
echo "Done. IPA should be under build/ios/ipa/"
echo "Upload with Transporter, or:"
echo "  xcrun altool --upload-app --type ios -f build/ios/ipa/*.ipa --apiKey KEY --apiIssuer ISSUER"
echo "Or open Xcode → Window → Organizer → Distribute App."
