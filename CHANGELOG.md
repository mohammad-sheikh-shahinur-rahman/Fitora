# Changelog

All notable changes to Fitora are documented in this file.

## [Unreleased]

### Changed
- **Complete UI translations for all 22 locales** — every ARB key (including AI Coach, Ramadan, and supplement strings) is now translated across Arabic, Bangla, German, Spanish, Persian, French, Hindi, Indonesian, Italian, Japanese, Korean, Dutch, Polish, Portuguese, Russian, Turkish, Ukrainian, Urdu, Vietnamese, Simplified Chinese, and Traditional Chinese.
- **Complete exercise catalogs for all 22 locales** — added exercise name and step-by-step technique translations for all 471 exercises across every non-English locale and filled gaps in existing catalogs. `l10n.dart` now wires every locale's catalog.

### Added
- Test asserting every shipped language covers every exercise name and step count.

### Fixed
- Polished literal translations and corrected plural word order in supplement, Ramadan, scanner, and streak strings across locales.

## [1.0.1] — 2026-12-19

### Fixed
- **AI model naming consistency** — model identifiers, UI labels, download URLs, and Android GGUF filenames now all agree on `Qwen2.5-0.5B` and `Qwen2.5-1.5B`. The advanced-model threshold (5.5 GB RAM) is shared by Dart and Kotlin.
- **JEFIT import timezone handling** — session start timestamps that cross midnight when converted from UTC to the device's local timezone (for example UTC+6) no longer lose the session start time and duration.
- **AI Coach localization** — all AI Coach and model manager strings go through the ARB localization catalog with full Bangla translations.
- **Missing translation entries** — filled the remaining 71 keys in all 20+ locales (Bangla translated; other locales explicitly carry English fallback). `flutter gen-l10n` now emits no untranslated-message warnings.
- **Analyzer cleanliness** — normalized quote style in `lib/l10n/catalog_bn.dart`; `flutter analyze` reports zero issues.

### Added
- GitHub Actions release workflow triggered by `v*` tags: runs tests, builds split APKs, generates `SHA256SUMS.txt`, and publishes a GitHub Release.
- GitHub Pages landing page under `landing/` with a deploy workflow.
- Dependabot configuration for GitHub Actions and Android Gradle dependencies.
- Documentation: `docs/ARCHITECTURE.md`, `docs/AI_MODELS.md`, `README.bn.md`, architecture diagrams, roadmap, FAQ, and refreshed contributing guide.
- Server tests now run in the main CI workflow.
- Repository metadata: description, topics, and v1.0.0 release artifacts with checksums.

### Changed
- Rewrote `RELEASE_NOTES.md` to match the actual `1.0.0+1` / `1.0.1+2` versioning.
- Updated self-hosting documentation links to the new repository.
- Refreshed README with screenshot gallery, download buttons, language links, documentation index, and roadmap.

## [1.0.0] — 2026-12-19

### Added
- First public Fitora release: rebranded from GymMane with Fitora identity, icons, splash screens, theme tokens, package ID `com.itamadersomajinc.fitora`, and 22 localization catalogs.
- v1.0.0 release artifacts (`Fitora-arm64-v8a.apk`, `Fitora-armeabi-v7a.apk`, `Fitora-x86_64.apk`).
- Screenshot gallery in README and initial changelog.

### Fixed
- JEFIT import dropping session start time/duration across timezone midnight boundaries.
- AI Coach localization gaps and analyzer issues.
