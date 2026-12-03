#!/usr/bin/env bash
# Pre-flight for a release, run BEFORE the build. Usage: scripts/check-release.sh <versionName> [CHANGELOG.md]
# Fails if the changelog has no "## [<version>]" section, or the section has no "### What to check".
set -euo pipefail
VER="${1:?usage: check-release.sh <versionName> [changelog]}"
CL="${2:-CHANGELOG.md}"
HEAD="## [${VER}]"
SECTION=$(awk -v h="$HEAD" 'substr($0,1,length(h))==h{g=1;next} g&&substr($0,1,4)=="## ["{exit} g' "$CL")
if [ -z "$SECTION" ]; then
  echo "::error::$CL has no '$HEAD' section. Copy docs/RELEASE_TEMPLATE.md into it first."
  exit 1
fi
if ! grep -q '^### What to check' <<<"$SECTION"; then
  echo "::error::The '$HEAD' section has no '### What to check' list (see docs/RELEASE_TEMPLATE.md)."
  exit 1
fi
if ! grep -q '^### Known issues' <<<"$SECTION"; then
  echo "::error::The '$HEAD' section has no '### Known issues' list (write 'None known.' if there are none)."
  exit 1
fi
echo "ok: $CL has a complete '$HEAD' section"
