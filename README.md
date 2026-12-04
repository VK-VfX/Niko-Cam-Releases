# Niko's Cam releases

[![Latest release](https://img.shields.io/github/v/release/nikezxvera/niko-cam-releases?label=latest)](https://github.com/nikezxvera/niko-cam-releases/releases/latest)

Niko's Cam is a Pro camera app for Android built with Camera2 and Jetpack Compose, with a
dark pro-style UI, RAW/DNG capture, Burst HDR and Deep Night merging, Looks and custom LUTs.

This repository is the only place Niko's Cam is released. The private source repository
never publishes anything.

## Get the app

1. Open the [latest release](https://github.com/nikezxvera/niko-cam-releases/releases/latest).
2. Download the file named `niko-cam-X.Y.Z.apk` (the app). `version.json` is only for the in-app updater: you do not need it.
3. Open the APK on your phone and allow installs from your browser or file manager when Android asks.
4. Already installed? The app checks for updates itself and offers them in the app.

Each release page says **What's new**, **What to check** and **Known issues**. The full history is in [CHANGELOG.md](CHANGELOG.md).

Credits and licences: see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) (also inside the app: Settings > About > Credits and licences).

## Links

- All releases: https://github.com/nikezxvera/niko-cam-releases/releases
- What changed: [CHANGELOG.md](CHANGELOG.md)
- How to write release notes: [docs/RELEASE_TEMPLATE.md](docs/RELEASE_TEMPLATE.md)

## Versions

- `X.Y.Z` is a stable release. 3.1.0 was the first stable 3.1; later stable versions use the same channel.
- `X.Y.Z-beta.N` was a test build made on the way to a stable version. Betas are listed for history; install the newest stable.

## How a release is made

The manual workflow "Build and release" in this repository builds the private source,
signs it, checks the signing certificate, publishes the APK and `version.json` to the
`never-spiral-apk-builds` branch, tags `vX.Y.Z` and creates the GitHub Release, using
that version's section of `CHANGELOG.md` as the notes. A real release fails in the first minute if
`CHANGELOG.md` has no complete section for the version (`scripts/check-release.sh`).

## Signing

Releases are signed with the Nikezvera release key. Certificate SHA-256 fingerprint:

`5D:1E:B0:A9:2F:DF:E3:A6:41:28:72:11:4B:6F:4A:94:B2:16:4C:FA:64:F2:42:05:E0:7F:76:BF:14:09:B8:0F`

Each release run prints the signer certificate in its "Verify the signing key" step and
refuses to publish if it does not match this key, or if the APK is signed with the debug key.

## Reports and the update branch

- The source is the private repository `nikezxvera/niko-cam-plus` (no public URL). Its `docs/RUNBOOK.md` and `docs/ARCHITECTURE.md` explain builds, releases and the photo pipeline.
- The branch `never-spiral-apk-builds` is written by the release workflow only (the APK and `version.json`). Do not edit, rename or delete it by hand: installed apps read it to update.
- `CHANGELOG.md` is the source of the release notes: a release uses its `## [x.y.z]` section as the GitHub Release body, plus any note typed when the release is started.
- To report a problem, use "Share report" in the app and send it with the version shown in the app; it summarises the last shots and settings (no location or file names).

## Making a release (maintainer)

`scripts/release.sh <source-ref> <versionName> <versionCode>` runs the whole sequence: changelog pre-flight, dry run,
wait, publish, wait, then `scripts/verify-release.sh` (version.json, APK hash, tag and release). It publishes only
when the dry run is green. Add `--dry-only` to stop after the dry run. Needs `gh`, `jq` and `git`.
