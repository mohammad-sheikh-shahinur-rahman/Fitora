# Fitora Release Notes — v1.0.1 (Build 2)

**Product:** Fitora — *Fitness tracking, refined.*  
**Publisher:** IT Amadersomaj Inc.  
**Package:** `com.itamadersomajinc.fitora`  
**License:** GPL-3.0 with Additional Terms

## Summary

Fitora is a free, 100% offline AI fitness coach and workout tracker for Android. This release packs the on-device GGUF coach, interactive body map, 470+ exercises, nutrition tracking, Wear OS support, self-hosting, and full Bangla localization into a polished, privacy-first app.

## Highlights

- **On-device AI Coach** — quantized GGUF models (`Qwen2.5-0.5B` for 4GB RAM devices, `Qwen2.5-1.5B` for 6GB+ RAM devices) running locally through `llama.cpp`; no cloud, no API keys.
- **Workout logging** — interactive body heatmap, 470+ exercises, warm-up/drop/failure/rest-pause/cluster sets, RPE/RIR, supersets, smart rest timer with live notification controls.
- **Analytics** — strength curves, estimated 1RM, activity heatmap, muscle recovery map, body measurements and progress photos.
- **Nutrition** — meals, macros, fasting & Ramadan mode, food library, supplement streaks, AI-assisted food entry.
- **Localization** — full Bangla (বাংলা) and English AI, 22 app locales, translated exercise catalogs.
- **Data ownership** — local storage, CSV/PDF/ZIP export, imports from Hevy, Strong, StrongLifts, Liftosaur, FitNotes, JEFIT, Garmin and more.
- **Extras** — Wear OS companion, home screen widgets, quick tiles, NFC gym pass, and an optional self-hosted sync server.

## What's new / fixed in v1.0.1

- **Accurate AI model names & files** — aligned model identifiers, download URLs, and stored GGUF filenames to the actual `Qwen2.5-0.5B` and `Qwen2.5-1.5B` models shown in the UI. Recommended model now switches at 5.5 GB RAM in both Dart and Kotlin.
- **JEFIT import timezone fix** — session start timestamps that cross midnight when converted from UTC to local time (e.g. UTC+6) no longer lose the start time and duration.
- **AI Coach localization** — all AI Coach and model manager strings moved to the ARB localization catalog with full Bangla translations.
- **Complete localization catalogs** — filled the remaining 71 missing entries across all 20+ locales (Bangla translated; others with explicit English fallback) and regenerated delegates. `flutter gen-l10n` reports no untranslated messages.
- **Analyzer cleanup** — normalized quote style in the generated Bangla exercise catalog; `flutter analyze` reports zero issues.
- **CI, release & docs** — added auto-release workflow with `SHA256SUMS.txt`, Dependabot config, landing page workflow, architecture/AI model docs, Bangla README, changelog, and refreshed repository metadata.

## Compatibility & Data Preservation

- Local storage keys (`gymmane_v1`, `gm_*`), media directories, ZIP backup schemas, AI meal/food JSON schemas, and NFC tag compatibility (`fitora://today` and legacy `gymmane://today`) remain preserved.
- Users upgrading from v1.0.0 will need to re-download the AI model once because model filenames were corrected to match the actual GGUF files.
- Because the Android `applicationId` changed from `com.gymmane.app` to `com.itamadersomajinc.fitora`, Android treats Fitora as a distinct app package from GymMane. Export a ZIP backup from GymMane and restore it in Fitora to migrate.

## Install

Download the APK for your device ABI from the GitHub Release:

- `Fitora-arm64-v8a.apk` — most modern phones
- `Fitora-armeabi-v7a.apk` — older 32-bit devices
- `Fitora-x86_64.apk` — emulators / x86 devices
- `SHA256SUMS.txt` — checksums for verification

## Quality

- 1277 Flutter tests passing (3 skipped)
- 14 server tests passing
- `flutter analyze`: no issues
