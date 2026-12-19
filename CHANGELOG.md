# Changelog

All notable changes to Fitora are documented in this file.

## [Unreleased]

### Fixed
- **JEFIT import timezone handling** — session start timestamps that cross midnight when converted from UTC to the device's local timezone (for example UTC+6) no longer lose the session start time and duration. Dates within one day of the `mydate` column are treated as the same session.
- **AI Coach localization** — all AI Coach and model manager strings now go through the ARB localization catalog instead of hard-coded English/Bangla ternaries. Full Bangla translations are included; other locales use the English fallback.
- **Analyzer cleanliness** — normalized quote style in the generated Bangla exercise catalog (`lib/l10n/catalog_bn.dart`), bringing `flutter analyze` to zero issues.

### Documentation
- Added screenshot gallery to `README.md`.
- Added this changelog.
