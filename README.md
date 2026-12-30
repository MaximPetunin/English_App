# English App — Updates Repository

This repository hosts OTA updates for **English Pet** (CEFR A1):

- `version.json` — latest APK release metadata (version, build number, download URL, changelog).
- `content_manifest.json` — version map for dynamic lesson/content updates.
- `content/lessons/units/` — downloadable unit JSON files (`unit_01.json` .. `unit_14.json` and future A2 units).

To publish a new full APK update:
1. Build `app-release.apk`.
2. Create a GitHub Release tagged `vX.Y.Z` and attach `app-release.apk`.
3. Update `version.json` with the new `version`, higher `build` number, and `changelog`.

To publish a content-only update (no APK rebuild needed):
1. Replace the updated file under `content/lessons/units/`.
2. Increment its integer version in `content_manifest.json`.
