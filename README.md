# Oi Digital – Wear OS Watch Face

A Watch Face Format (WFF) watch face for Wear OS (e.g. Pixel Watch 4) with:

- **Digital time** in [Oi](https://fonts.google.com/specimen/Oi) font, slightly oversized
- **~20% vertical bulge** on the time (scaleY on a Group)
- **Date line** in the top third: day abbreviation (MON, TUE, …) and day number, centered

## Requirements

- **JDK 17+** (for Gradle; set `JAVA_HOME` if needed)
- **Android SDK** with Wear OS / API 35+ (or open in Android Studio to use bundled SDK)
- **Android Studio** (recommended) for WFF validation and run configurations

### Ubuntu 25.10: install JDK and Android SDK

From the project root:

1. **Install JDK, adb, unzip, curl (requires sudo):**
   ```bash
   sudo ./scripts/install-ubuntu-deps.sh
   ```

2. **Install Android SDK under `$HOME/Android/Sdk` (no sudo):**
   ```bash
   ./scripts/setup-android-sdk.sh
   ```

3. **Set environment and build** (add to `~/.zshrc` for zsh, or `~/.bashrc`; or run before building):
   ```bash
   export ANDROID_HOME="$HOME/Android/Sdk"
   export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools"
   ./gradlew assembleDebug
   ```

## Project layout

- `app/src/main/res/raw/watchface.xml` – WFF definition (date + digital clock + bulge)
- `app/src/main/res/font/oi.ttf` – Oi font from Google Fonts
- `app/src/main/res/xml/watch_face_info.xml` – watch face metadata and preview
- `app/src/main/res/drawable/preview.xml` – placeholder preview drawable (replace with a screenshot for store listing)

## Build and run

From the project root, with JDK and (if needed) `ANDROID_HOME` set:

```bash
./gradlew assembleDebug
# or
./gradlew bundleRelease   # for release AAB
```

**Android Studio:** Open the project, use the Wear OS watch face run configuration to deploy to a device or emulator and set the watch face.

## Validation before publishing

1. **WFF validation** (same as Android Studio’s built-in WFF checks):
   ```bash
   ./scripts/verify-wff.sh
   ```
   Uses the [google/watchface](https://github.com/google/watchface) validator; on first run it builds and caches the validator in `.cache/`. Or open the project in **Android Studio** and use its WFF validation on `res/raw/watchface.xml`.
2. **Memory footprint** (Play-style check on the release AAB):
   ```bash
   ./gradlew bundleRelease
   ./scripts/run-memory-footprint.sh
   ```
   Builds the [memory-footprint](https://github.com/google/watchface/tree/main/play-validations) tool from google/watchface and runs it. Optional: pass a path to another AAB as the first argument.

## Publish

- Build the release AAB: `./gradlew bundleRelease`
- Upload to [Google Play](https://support.google.com/googleplay/android-developer/answer/13560201) as a Wear OS app (watch face only; no companion app logic in this bundle).
- Alternatively use [Watch Face Push](https://developer.android.com/training/wearables/watch-face-push) or other distribution.

## Format and versions

- **WFF version:** 4 (declared in `AndroidManifest.xml`).
- **minSdk / targetSdk:** 35 (adjust to 36 when targeting Wear OS 6 only).
- Logical canvas: 450×450; platform scales to device (e.g. Pixel Watch 4 456×456).
