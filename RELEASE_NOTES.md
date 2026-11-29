# Fitora Release Notes — v2.5.0 (Build 16)

**Product:** Fitora — *Fitness tracking, refined.*  
**Publisher:** IT Amadersomaj Inc.  
**Category:** Health & Fitness  
**Application ID / Package:** `com.itamadersomajinc.fitora`

## Summary

This release introduces **Fitora**, a minimal, version-controlled rebranding of the existing offline-first Android / Flutter fitness tracking application. All existing training, progress, nutrition, widget, and Wear OS features—along with offline/local storage and zero mandatory network dependencies—are preserved intact.

## Rebranding Changes

- **App Identity & Display Name:** Updated display name from `GymMane` to `Fitora` across Android manifests, launcher aliases, shortcuts, Wear OS tiles, home screen widgets, web manifest, and in-app screens.
- **Package & Application ID:** Migrated Android `applicationId`, `namespace`, and Kotlin package from `com.gymmane.app` to `com.itamadersomajinc.fitora`.
- **Launcher Icon & Variants:** Designed and generated the Fitora geometric `"F"` monogram icon across all Android mipmap densities, adaptive foreground/monochrome layers, notification status icon (`ic_stat_fitora`), web icons, and all 11 selectable in-app icon variants.
- **Splash Screen:** Configured light (`#F7F3EE`) and dark (`#0E0D0C`) Android launch backgrounds with the Fitora splash logo (`launch_background.xml`, `values-v31/styles.xml`) and updated the web loader splash.
- **Theme Brand Tokens:** Refined `GymColors` (`lib/theme/app_colors.dart`) and Android live-notification colors (`values/live.xml`, `values-night/live.xml`) with Fitora's Obsidian & Warm Copper/Amber tokens while maintaining WCAG AAA/AA contrast.
- **Settings / About & Attribution:** Updated the About screen (`lib/screens/about_screen.dart`) with Fitora branding, tagline (*"Fitness tracking, refined."*), publisher **IT Amadersomaj Inc.**, and the GPL-3.0 Section 7(b) attribution (*"Based on GymMane by InlitX"*).
- **Flutter & Localization:** Renamed Dart package to `fitora` (`pubspec.yaml`, `FitoraApp`), updated exports/PDFs/share cards to Fitora naming, and refreshed all 22 localization ARB files while keeping external `GymMane Scanner` references accurate.
- **Metadata, README & Build Artifacts:** Updated `README.md`, Fastlane store metadata (`fastlane/metadata/android/en-US/`), CI workflows (`.github/workflows/build-apk.yml`, `build-ios.yml`), and Fitora-named release artifacts (`Fitora-*.apk`, `Fitora-release.aab`).

## Compatibility & Data Preservation

- Local `SharedPreferences` storage keys (`gymmane_v1`, `gm_*`), media directories, ZIP backup schemas, AI meal/food JSON schemas, and NFC tag compatibility (`fitora://today` and legacy `gymmane://today`) remain preserved.
- Note: Because the Android `applicationId` changed to `com.itamadersomajinc.fitora`, Android treats Fitora as a distinct app package from `com.gymmane.app`. Existing users migrating from GymMane can export a ZIP backup from GymMane and restore it in Fitora.
