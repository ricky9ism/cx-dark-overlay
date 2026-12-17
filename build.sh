#!/bin/bash
# Build the CX Dark Overlay KernelSU/Magisk module zip.
# Requires: JDK 17 on PATH, Android SDK with platform android-34 and
# build-tools 34.0.0. Set ANDROID_HOME if it is not ~/android-sdk.
set -e
cd "$(dirname "$0")"
ANDROID_HOME="${ANDROID_HOME:-$HOME/android-sdk}"
BT="$ANDROID_HOME/build-tools/34.0.0"
PLATFORM="$ANDROID_HOME/platforms/android-34/android.jar"
VERSION="3.6"
VERSION_CODE="27"
OUT="build"
rm -rf "$OUT" && mkdir -p "$OUT"

echo "== build stub (CX resource IDs, build-time only) =="
"$BT/aapt2" compile --dir stub/res -o "$OUT/stub-compiled.zip"
"$BT/aapt2" link -o "$OUT/stub.apk" --manifest stub/AndroidManifest.xml \
  -I "$PLATFORM" "$OUT/stub-compiled.zip"

echo "== aapt2 compile =="
"$BT/aapt2" compile --dir src/res -o "$OUT/compiled.zip"

echo "== aapt2 link =="
"$BT/aapt2" link -o "$OUT/overlay-unsigned.apk" \
  --manifest src/AndroidManifest.xml \
  -I "$PLATFORM" \
  -I "$OUT/stub.apk" \
  "$OUT/compiled.zip" \
  --auto-add-overlay \
  --version-code "$VERSION_CODE" --version-name "$VERSION"

echo "== zipalign + sign =="
"$BT/zipalign" -f -p 4 "$OUT/overlay-unsigned.apk" "$OUT/overlay-aligned.apk"
if [ ! -f overlay.keystore ]; then
  keytool -genkeypair -v -keystore overlay.keystore -storepass android \
    -alias overlaykey -keypass android -keyalg RSA -keysize 2048 \
    -validity 10000 -dname "CN=CX Dark Overlay,O=Community,C=ID" > /dev/null 2>&1
fi
"$BT/apksigner" sign --ks overlay.keystore --ks-pass pass:android \
  --key-pass pass:android --ks-key-alias overlaykey \
  --out "$OUT/CXDarkOverlay.apk" "$OUT/overlay-aligned.apk"

echo "== package module zip =="
mkdir -p module/system/product/overlay
cp "$OUT/CXDarkOverlay.apk" module/system/product/overlay/CXDarkOverlay.apk
for f in module/customize.sh module/action.sh; do sh -n "$f"; done
rm -f "CXDarkOverlay-v$VERSION.zip"
(cd module && zip -r "../CXDarkOverlay-v$VERSION.zip" . -x '*.DS_Store')
sha256sum "CXDarkOverlay-v$VERSION.zip"
echo "OK: ./CXDarkOverlay-v$VERSION.zip"
