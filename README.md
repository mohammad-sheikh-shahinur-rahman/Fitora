<div align="center">

<img src="assets/img/logo_512.png" width="130" alt="Fitora App Icon" />

# **Fitora — Offline AI Fitness Coach & Workout Tracker**

### **Fitness Tracking & On-Device Local AI Intelligence, Refined.**

A free, 100% offline, privacy-first workout tracker & local AI fitness coach for Android.<br/>
Developed & Published by **IT Amadersomaj Inc.**

<br/>

<p>
  <img alt="Android 7.0+" src="https://img.shields.io/badge/Android-7.0%2B-12161C?style=for-the-badge&logo=android&logoColor=C4EE00" />
  <img alt="Flutter 3.x" src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img alt="Local AI LLM" src="https://img.shields.io/badge/AI-On--Device%20GGUF-C4EE00?style=for-the-badge&logo=cpu&logoColor=black" />
  <img alt="100% Offline" src="https://img.shields.io/badge/Data-100%25%20Offline-84CC16?style=for-the-badge" />
  <img alt="Bangla Localization" src="https://img.shields.io/badge/Language-Bangla%20%26%2020%2B%20Locales-006A4E?style=for-the-badge" />
  <img alt="License GPLv3" src="https://img.shields.io/badge/License-GPLv3-FF3D00?style=for-the-badge&logo=gnu&logoColor=white" />
</p>

</div>

---

## 🌟 Overview

**Fitora** is a premium, open-source, privacy-first mobile fitness intelligence system. It combines interactive body-map workout logging, real-time rest timers, progress analytics, nutrition tracking, and an **On-Device Local AI Fitness Coach**—all running 100% offline on your phone with zero cloud tracking, zero ads, and zero subscriptions.

---

## 📸 Screenshots

| Home | Progress | Train | Session |
| --- | --- | --- | --- |
| ![Home](docs/screenshots/01-home.png) | ![Progress](docs/screenshots/02-progress.png) | ![Train](docs/screenshots/03-train.png) | ![Session](docs/screenshots/04-session.png) |

| History | Exercise Library | Routines | Nutrition |
| --- | --- | --- | --- |
| ![History](docs/screenshots/05-history.png) | ![Library](docs/screenshots/06-library.png) | ![Routines](docs/screenshots/07-routines.png) | ![Nutrition](docs/screenshots/13-nutrition.png) |

---

## 🚀 Highlights & Features

### 🤖 100% Offline Local AI Fitness Coach
- **On-Device Local LLM Engine**: Powered by quantized GGUF models (`Qwen3.5-0.8B` for 4GB RAM devices and `Qwen3.5-2B Q4_K_M` for 6GB+ RAM devices) via native C++/NDK `llama.cpp` runner.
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

### 🌐 100% Localization & Multilingual Support
- **1-Click Bangla (বাংলা) Localization**: Complete translation for every UI screen, 470+ exercise names, and step-by-step technique guides in clear, natural Bangla.
- **20+ Global Locales**: English, Bangla, Spanish, German, French, Arabic, Hindi, Japanese, Italian, Portuguese, and more.

### 🔒 Complete Privacy & Data Ownership
- **100% Offline Storage**: All training data is stored locally in device storage.
- **Import & Export**: Support for CSV exports, PDF reports, ZIP backups, and imports from Hevy, Strong, Liftosaur, FitNotes, and JEFIT.

---

## 🏗️ Technical Architecture

```
Fitora Project Architecture
├── Frontend UI Layer: Flutter (Dart) with Material 3 & Phosphor Icons
├── State & Store: Reactive Signals / Listenable Store (fit_state.dart)
├── Local AI Engine: Native Kotlin NDK + C++ llama.cpp GGUF runner (AiCoachEngine.kt)
├── IPC Channel: MethodChannel ('fitora/ai_coach') for token streaming
├── Background Downloader: Android System DownloadManager
├── Localization: Flutter L10n (catalog_bn.dart, app_bn.arb)
└── Native Platforms: Android (Kotlin), iOS (Swift), Wear OS
```

---

## 💻 Building & Running from Source

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.24+ recommended)
- [Android Studio](https://developer.android.com/studio) / Android NDK 25+
- Java JDK 17+

### Commands

```bash
# 1. Clone the repository
git clone https://github.com/mohammad-sheikh-shahinur-rahman/Fitora-Fitness-Tracking-Offline-AI-Fitness-Coach-Refined..git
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
