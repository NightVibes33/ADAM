#!/usr/bin/env bash
# Build ADAM for iphoneos and package the resulting Terminus.app into an IPA.
# This intentionally follows the Cyanide-terminus Ubuntu/iDroid build path:
# xcodebuild build, then a plain unsigned Payload archive.

set -euo pipefail

cd "$(dirname "$0")/.."

SCHEME="${SCHEME:-Terminus}"
CONFIG="${CONFIG:-Release}"
SDK="${SDK:-iphoneos}"
PROJECT="Terminus.xcodeproj"
DERIVED="$PWD/build/DerivedData"
APP_NAME="Terminus.app"
IPA_PREFIX="ADAM-iPhone16-24A446"

case "$SDK" in
    iphoneos*) SDK_PLATFORM="iphoneos" ;;
    iphonesimulator*) SDK_PLATFORM="iphonesimulator" ;;
    *)
        echo "error: unsupported SDK '$SDK'" >&2
        exit 1
        ;;
esac

PRODUCT_DIR="$DERIVED/Build/Products/${CONFIG}-${SDK_PLATFORM}"
XCODEBUILD_EXTRA=()

if [ -n "${ARCHS:-}" ]; then
    XCODEBUILD_EXTRA+=("ARCHS=$ARCHS")
fi
if [ -n "${IPHONEOS_DEPLOYMENT_TARGET:-}" ]; then
    XCODEBUILD_EXTRA+=("IPHONEOS_DEPLOYMENT_TARGET=$IPHONEOS_DEPLOYMENT_TARGET")
fi

mkdir -p build

echo "==> xcodebuild ($SCHEME / $CONFIG / $SDK)"
XCODEBUILD_ARGS=(
    -project "$PROJECT"
    -scheme "$SCHEME"
    -sdk "$SDK"
    -configuration "$CONFIG"
    -destination "generic/platform=iOS"
    -derivedDataPath "$DERIVED"
    CODE_SIGNING_ALLOWED=NO
    CODE_SIGNING_REQUIRED=NO
    CODE_SIGN_IDENTITY=""
    "${XCODEBUILD_EXTRA[@]}"
    build
)

if command -v xcbeautify >/dev/null 2>&1; then
    xcodebuild "${XCODEBUILD_ARGS[@]}" | xcbeautify --quiet
else
    xcodebuild "${XCODEBUILD_ARGS[@]}"
fi

APP_PATH="$PRODUCT_DIR/$APP_NAME"
if [ ! -d "$APP_PATH" ]; then
    echo "error: $APP_PATH not found after build" >&2
    exit 1
fi

if [ "$SDK_PLATFORM" = "iphonesimulator" ]; then
    echo "==> simulator app $APP_PATH"
    exit 0
fi

VERSION=$(/usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" \
    "$APP_PATH/Info.plist" 2>/dev/null || true)
if [ -z "$VERSION" ]; then
    VERSION="1.0"
fi

IPA_OUT="$PWD/build/${IPA_PREFIX}-${VERSION}.ipa"
STAGE="$(mktemp -d -t adam-ipa)"
trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$STAGE/Payload"
cp -R "$APP_PATH" "$STAGE/Payload/"

rm -f "$IPA_OUT"
( cd "$STAGE" && zip -qry "$IPA_OUT" Payload )

SIZE=$(du -h "$IPA_OUT" | cut -f1)
echo "==> wrote $IPA_OUT ($SIZE)"
