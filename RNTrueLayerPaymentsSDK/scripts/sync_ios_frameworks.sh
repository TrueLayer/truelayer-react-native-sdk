#!/bin/bash
# Copies the iOS SDK XCFrameworks of the given version from the public
# TrueLayer-iOS-SDK repo into ios/Frameworks, which the podspec vendors.
# Usage: ./scripts/sync_ios_frameworks.sh 4.1.11
set -euo pipefail

VERSION="${1:?Usage: $0 <ios-sdk-version>}"
cd "$(dirname "$0")/.."

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

curl -fsSL "https://github.com/TrueLayer/TrueLayer-iOS-SDK/archive/refs/tags/${VERSION}.tar.gz" \
  | tar -xz -C "$TMP_DIR"

rm -rf ios/Frameworks
mkdir -p ios/Frameworks
cp -R "$TMP_DIR/TrueLayer-iOS-SDK-${VERSION}/Frameworks/." ios/Frameworks/
echo "$VERSION" > ios/Frameworks/VERSION

echo "Copied iOS SDK ${VERSION} frameworks into ios/Frameworks"
