#!/usr/bin/env bash
# Post-publish check. Usage: scripts/verify-release.sh <versionName> <versionCode>   (run in a clone, needs gh + git)
# Checks version.json on the update branch, that the APK hash matches it, and that the release and tag exist.
set -euo pipefail
VER="${1:?usage: verify-release.sh <versionName> <versionCode>}"
CODE="${2:?usage: verify-release.sh <versionName> <versionCode>}"
REPO="${REPO:-nikezxvera/niko-cam-releases}"
BR=never-spiral-apk-builds
git fetch -q origin "$BR"
J=$(git show "origin/$BR:version.json")
echo "$J"
[ "$(jq -r .versionCode <<<"$J")" = "$CODE" ] || { echo "FAIL: versionCode is not $CODE"; exit 1; }
[ "$(jq -r .versionName <<<"$J")" = "$VER" ]  || { echo "FAIL: versionName is not $VER"; exit 1; }
WANT=$(jq -r .sha256 <<<"$J")
GOT=$(git show "origin/$BR:niko-cam-release.apk" | sha256sum | cut -d' ' -f1)
[ "$WANT" = "$GOT" ] || { echo "FAIL: APK sha256 $GOT != version.json $WANT"; exit 1; }
gh api "repos/$REPO/releases/tags/v$VER" --jq '{name,assets:[.assets[].name]}'
echo "PASS: $VER ($CODE) published, hash matches, release v$VER exists"
