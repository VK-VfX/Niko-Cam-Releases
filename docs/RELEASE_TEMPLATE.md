# Release notes template

Copy this block to the top of `CHANGELOG.md` (below `## [Unreleased]`), fill it in, and push to `main`
before dispatching "Build and release". The release workflow fails early if the section is missing.
Write for the person holding the phone: what they will see, not what changed in the code.

```markdown
## [x.y.z] - YYYY-MM-DD

One sentence: what this release is about.

### What's new
- **Short name.** What the user sees or can now do.

### Fixed
- What was wrong, in plain words.

### What to check
- A step the owner can do on the phone, with the expected result.

### Known issues
- Anything not working yet, or "None known."
```

Rules: no Google/Pixel/HDR+/Night Sight names in user-facing text; "What to check" and "Known issues" are
required (`scripts/check-release.sh` enforces both); say plainly when a change is unverified on a phone.
