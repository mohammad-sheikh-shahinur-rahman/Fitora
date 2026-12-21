<div align="center">

<img src="assets/img/logo_512.png" width="130" alt="Fitora App Icon" />

# **Fitora — Offline AI Fitness Coach & Workout Tracker**

### **Fitness Tracking & On-Device Local AI Intelligence, Refined.**

A free, 100% offline, privacy-first workout tracker & local AI fitness coach for Android.<br/>
Developed & Published by **IT Amadersomaj Inc.**

<br/>

<p>
  <a href="https://github.com/mohammad-sheikh-shahinur-rahman/Fitora/releases/latest">
    <img alt="Download APK" src="https://img.shields.io/badge/Download-APK%20v1.0.1-C4EE00?style=for-the-badge&logo=android&logoColor=12161C" />
  </a>
  <img alt="Release" src="https://img.shields.io/github/v/release/mohammad-sheikh-shahinur-rahman/Fitora?style=for-the-badge&logo=github&color=84CC16" />
  <img alt="Android 7.0+" src="https://img.shields.io/badge/Android-7.0%2B-12161C?style=for-the-badge&logo=android&logoColor=C4EE00" />
  <img alt="Flutter 3.41+" src="https://img.shields.io/badge/Flutter-3.41%2B-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img alt="Local AI LLM" src="https://img.shields.io/badge/AI-On--Device%20GGUF-C4EE00?style=for-the-badge&logo=cpu&logoColor=black" />
  <img alt="100% Offline" src="https://img.shields.io/badge/Data-100%25%20Offline-84CC16?style=for-the-badge" />
  <img alt="Bangla Localization" src="https://img.shields.io/badge/Language-Bangla%20%26%2020%2B%20Locales-006A4E?style=for-the-badge" />
  <img alt="License GPLv3" src="https://img.shields.io/badge/License-GPLv3-FF3D00?style=for-the-badge&logo=gnu&logoColor=white" />
</p>

**English** · [বাংলা](README.bn.md) · [Español](docs/readme/README.es.md) · [Italiano](docs/readme/README.it.md) · [中文](docs/readme/README.zh.md)

</div>

---

## 📸 Screenshots

| Home | Progress | Train | Session |
| --- | --- | --- | --- |
| ![Home](docs/screenshots/01-home.png) | ![Progress](docs/screenshots/02-progress.png) | ![Train](docs/screenshots/03-train.png) | ![Session](docs/screenshots/04-session.png) |

| History | Exercise Library | Routines | Nutrition |
| --- | --- | --- | --- |
| ![History](docs/screenshots/05-history.png) | ![Library](docs/screenshots/06-library.png) | ![Routines](docs/screenshots/07-routines.png) | ![Nutrition](docs/screenshots/13-nutrition.png) |

---

## 🌟 Overview

**Fitora** is a premium, open-source, privacy-first mobile fitness intelligence system. It combines interactive body-map workout logging, real-time rest timers, progress analytics, nutrition tracking, and an **On-Device Local AI Fitness Coach**—all running 100% offline on your phone with zero cloud tracking, zero ads, and zero subscriptions.

---

## 🚀 Highlights & Features

### 🤖 100% Offline Local AI Fitness Coach
- **On-Device Local LLM Engine**: Powered by quantized GGUF models (`Qwen2.5-0.5B` for 4GB RAM devices and `Qwen2.5-1.5B Q4_K_M` for 6GB+ RAM devices) via native C++/NDK `llama.cpp` runner.
- **Zero Cloud & Zero API Keys**: Runs 100% on your device's CPU/GPU. No internet connection or API keys required.
- **Grounded Context Intelligence**: Analyzes your workout history, current streak, body stats, and exercise catalog to provide personalized training, form, and recovery advice.
- **Background Downloader**: Android `DownloadManager` integration downloads model files in the background even if you exit the app.
- **Full Bangla (বাংলা) & English AI**: Real-time token streaming with instant answers in fluent Bangla or English.

### 🏋️ Workout Logging & Interactive Body Map
- **3D-Style Body Heatmap**: Tap muscles directly on an interactive body map to filter exercises or target specific muscle groups.
- **470+ Built-in Exercises**: Complete with step-by-step technique guides, equipment tags, and muscle target maps.
- **Advanced Set Types**: Log warm-up, drop sets, failure sets, rest-pause, cluster sets, RPE/RIR, and supersets.
- **Smart Rest Timer & Cues**: Automated countdown timers with custom sound effects, vibration, and live notification bar controls.
- **Adaptive App Icons**: Light, dark, and material adaptive app icon themes.

### 📊 Progress Analytics & Body Metrics
- **Strength Curves & Estimated 1RM**: Track your 1-Rep Max progress across rep ranges over time.
- **Activity Heatmap Grid**: GitHub-style activity calendar displaying workout frequency and consistency.
- **Muscle Recovery Map**: Visual indication of trained muscles vs. fully recovered muscle groups.
- **Body & Progress Timeline**: Track body weight, 10+ body measurements, and progress photos over time.

### 🥗 Nutrition Tracking
- Meals, macros, fasting & Ramadan mode, food library, supplement streaks, and AI-assisted food entry.

### 🌐 100% Localization & Multilingual Support
- **Full 22-Locale Translations**: Every UI string, nutrition/Ramadan entry, and all 471 exercise names with step-by-step technique guides are translated across Bangla, Arabic, German, Spanish, Persian, French, Hindi, Indonesian, Italian, Japanese, Korean, Dutch, Polish, Portuguese, Russian, Turkish, Ukrainian, Urdu, Vietnamese, Chinese (Simplified & Traditional), and English.
- **1-Click Bangla (বাংলা) Localization**: Complete translation for every UI screen, 470+ exercise names, and step-by-step technique guides in clear, natural Bangla.

### 🔒 Complete Privacy & Data Ownership
- **100% Offline Storage**: All training data is stored locally in device storage.
- **Import & Export**: Support for CSV exports, PDF reports, ZIP backups, and imports from Hevy, Strong, Liftosaur, FitNotes, and JEFIT.

---

## 📥 Download & Install

- **Android APK (recommended):** grab the build for your device ABI from the [latest release](https://github.com/mohammad-sheikh-shahinur-rahman/Fitora/releases/latest)
  - `Fitora-arm64-v8a.apk` — most modern phones
  - `Fitora-armeabi-v7a.apk` — older 32-bit devices
  - `Fitora-x86_64.apk` — emulators and x86 devices
- **Verify downloads:** every release ships with a `SHA256SUMS.txt` file.
- **Build from source:** see [Building & Running from Source](#-building--running-from-source).

---

## 🏗️ Technical Architecture

```
Fitora Project Architecture
├── Frontend UI Layer: Flutter (Dart) with Material 3 & Phosphor Icons
├── State & Store: Reactive Signals / Listenable Store (fit_state.dart)
├── Local AI Engine: Native Kotlin NDK + C++ llama.cpp GGUF runner (AiCoachEngine.kt)
├── IPC Channel: MethodChannel ('fitora/ai_coach') for token streaming
├── Background Downloader: Android System DownloadManager
├── Localization: Flutter L10n (app_*.arb + catalog_*.dart for 22 locales)
└── Native Platforms: Android (Kotlin), iOS (Swift), Wear OS
```

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for a deeper architectural overview and data-flow diagrams.

---

## 💻 Building & Running from Source

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.41+ recommended)
- [Android Studio](https://developer.android.com/studio) / Android NDK 25+
- Java JDK 17+

### Commands

```bash
# 1. Clone the repository
git clone https://github.com/mohammad-sheikh-shahinur-rahman/Fitora.git
cd Fitora

# 2. Fetch Flutter packages
flutter pub get

# 3. Generate localized string delegates
flutter gen-l10n

# 4. Run on connected Android device
flutter run -d android

# 5. Build Release APK
flutter build apk --release --split-per-abi
```

### Tests & Quality

```bash
flutter analyze
flutter test
cd server && dart pub get && dart test
```

---

## 📚 Documentation

- [Architecture Overview](docs/ARCHITECTURE.md)
- [AI Models & On-Device Engine](docs/AI_MODELS.md)
- [Self-Hosting Server](SELFHOST.md)
- [Wear OS Companion](WEAR.md)
- [Translating Fitora](TRANSLATING.md)
- [Changelog](CHANGELOG.md) · [Release Notes](RELEASE_NOTES.md)
- [Contributing](CONTRIBUTING.md) · [Credits](CREDITS.md)

---

## 🗺️ Roadmap

Track live progress and planned work on the [Fitora Roadmap project board](https://github.com/users/mohammad-sheikh-shahinur-rahman/projects/7).

- [x] 100% offline local AI coach with on-device GGUF models
- [x] Full Bangla localization for UI, exercises, and AI answers
- [x] Wear OS companion, widgets, quick tiles, and NFC gym pass
- [x] Self-hosted sync server and import/export tooling
- [x] Complete community translations for all 20+ locales
- [ ] F-Droid and Play Store distribution polish
- [ ] Expanded automated test coverage and accessibility audit

---

## ❓ FAQ

**Does Fitora need an internet connection?**  
No. Core tracking, analytics, nutrition, and AI coaching work fully offline. The app only uses the network if you choose to download an AI model or sync with your own self-hosted server.

**Where is my data stored?**  
Locally on your device. You can export a ZIP backup, CSV, or PDF at any time.

**Which AI model should I download?**  
On 4GB RAM devices choose `Qwen2.5-0.5B` (lightweight, faster). On 6GB+ RAM devices choose `Qwen2.5-1.5B` for deeper reasoning.

**Is Fitora really free?**  
Yes. It is free and open source under GPL-3.0 with Additional Terms—no ads, no subscriptions, no accounts.

---

## 📄 License & Credits

- **Code License**: GPL-3.0 with Additional Terms.
- **Publisher**: **IT Amadersomaj Inc.**
- **Attribution**: Based on GymMane architecture.
- **Exercise Art**: Workout Guide by Bryl Lim & Everkinetic (CC BY-SA 4.0).
- **Fonts**: SIL Open Font License.

---

<div align="center">

<sub>Developed & Maintained with ❤️ by <b>IT Amadersomaj Inc.</b></sub>

</div>
