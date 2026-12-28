#!/usr/bin/env bash
# Build an unsigned arm64e Release IPA using the same wrapper path as
# NightVibes33/Cyanide-terminus.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"

export SCHEME="${SCHEME:-Terminus}"
export CONFIG="${CONFIG:-Release}"
export SDK="${SDK:-iphoneos}"
export ARCHS="${ARCHS:-arm64e}"
export IPHONEOS_DEPLOYMENT_TARGET="${IPHONEOS_DEPLOYMENT_TARGET:-16.0}"

exec "$ROOT/scripts/build.sh"
