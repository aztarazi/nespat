#!/bin/bash
# Build and install NeSpat into ~/Applications.
# Usage: DEVELOPMENT_TEAM=ABCDE12345 ./scripts/build.sh
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -z "${DEVELOPMENT_TEAM:-}" ]; then
  echo "Set DEVELOPMENT_TEAM to your Apple team ID (see README, 'Find your team ID')." >&2
  exit 1
fi
export DEVELOPMENT_TEAM
# Bundle id must be unique per developer team; default is derived from your login name.
export BUNDLE_ID="${BUNDLE_ID:-com.${USER//[^a-zA-Z0-9]/}.nespat}"

command -v xcodegen >/dev/null || { echo "Install XcodeGen first: brew install xcodegen" >&2; exit 1; }
xcodegen generate
xcodebuild -project NeSpat.xcodeproj -scheme NeSpat -configuration Release \
  -derivedDataPath build -allowProvisioningUpdates build

mkdir -p "$HOME/Applications"
pkill -x NeSpat 2>/dev/null || true
rm -rf "$HOME/Applications/NeSpat.app"
cp -R build/Build/Products/Release/NeSpat.app "$HOME/Applications/NeSpat.app"
open "$HOME/Applications/NeSpat.app"
echo "Installed to ~/Applications/NeSpat.app. Next: ./scripts/install-sudoers.sh"
