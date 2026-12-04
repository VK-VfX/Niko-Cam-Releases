#!/usr/bin/env bash
# One command for the whole release: dry run -> wait -> publish -> wait -> verify. Usage:
#   scripts/release.sh <plus-ref> <versionName> <versionCode> [--dry-only]
# Needs gh (REST only), jq, git. It never publishes unless the dry run is green. Run it from a clone of this repo.
set -euo pipefail
REF="${1:?usage: release.sh <plus-ref> <versionName> <versionCode> [--dry-only]}"; VER="${2:?}"; CODE="${3:?}"
REPO="${REPO:-nikezxvera/niko-cam-releases}"; CERT="${CERT:-5d1eb0a92fdf}"; WF=release-build.yml
bash "$(dirname "$0")/check-release.sh" "$VER"
dispatch() { gh api -X POST "repos/$REPO/actions/workflows/$WF/dispatches" -f ref=main -f "inputs[ref]=$REF" -f "inputs[publish]=$1" -f "inputs[expect_cert]=$CERT"; }
latest() { gh api "repos/$REPO/actions/workflows/$WF/runs?per_page=1" --jq '.workflow_runs[0]|"\(.id) \(.status) \(.conclusion // "-") \(.created_at)"'; }
wait_run() { # $1 = id of the previous newest run
  for _ in $(seq 1 90); do sleep 20; read -r id st co _ <<<"$(latest)"
    if [ "$id" != "$1" ] && [ "$st" = completed ]; then echo "run $id: $co"; [ "$co" = success ]; return; fi; done
  echo "timed out waiting for the run"; return 1; }
prev=$(latest | cut -d' ' -f1)
echo "== dry run"; dispatch false; wait_run "$prev" || { echo "dry run red: read the failing step, do not publish"; exit 1; }
[ "${4:-}" = "--dry-only" ] && { echo "dry run green, stopping (--dry-only)"; exit 0; }
prev=$(latest | cut -d' ' -f1)
echo "== publish"; dispatch true; wait_run "$prev" || { echo "publish run red"; exit 1; }
git fetch -q origin; bash "$(dirname "$0")/verify-release.sh" "$VER" "$CODE"
