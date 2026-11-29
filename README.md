<div align="center">

<img src="assets/img/logo_512.png" width="128" alt="Fitora App Icon" />

# Fitora

### **Fitness Tracking & Offline AI Fitness Coach, Refined.**

A free, 100% offline, privacy-first workout tracker & local AI fitness coach for Android.<br/>
Developed & Published by **IT Amadersomaj Inc.**

<br/>

<p>
  <img alt="Android 7.0+" src="https://img.shields.io/badge/Android-7.0%2B-12161C?style=for-the-badge&logo=android&logoColor=C4EE00" />
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img alt="Local AI" src="https://img.shields.io/badge/AI-On--Device%20LLM-C4EE00?style=for-the-badge&logo=cpu&logoColor=black" />
  <img alt="100% Offline" src="https://img.shields.io/badge/Data-100%25%20Offline-84CC16?style=for-the-badge" />
  <img alt="License GPLv3" src="https://img.shields.io/badge/License-GPLv3-FF3D00?style=for-the-badge&logo=gnu&logoColor=white" />
</p>

</div>

---

## 🌟 What is Fitora?

**Fitora** is a refined, open-source, privacy-first mobile fitness suite. It combines intuitive muscle-map workout logging, real-time rest timers, analytics, and an **On-Device Local AI Fitness Coach**—all running 100% offline on your device with zero cloud tracking, zero ads, and zero subscriptions.

---

## ✨ Key Features

### 🤖 100% Offline Local AI Fitness Coach
- **On-Device Intelligence**: Powered by quantized local LLMs (`Qwen3.5-0.8B` / `Qwen3.5-2B`) via native C++/NDK `llama.cpp` runtime.
- **Privacy First**: No cloud API keys, no network calls, and no personal fitness data leaves your phone.
- **Context-Aware Recommendations**: Analyzes your workout volume, streak, body stats, and exercise catalog to give personalized training & recovery advice.
- **Multilingual AI**: Full real-time streaming AI responses in **Bangla (বাংলা)** and English.

### 🏋️ Workout Logging & Training Suite
- **Interactive Body Heatmap**: Tap muscles on a 3D-styled body map to filter exercises or target specific muscle groups.
- **470+ Exercises & Custom Creator**: Complete with animations, step-by-step form instructions, and equipment tags.
- **Advanced Set Logging**: Log warm-up, drop sets, failure sets, rest-pause, cluster sets, RPE/RIR, and supersets.
- **Smart Rest Timer & Audio Cues**: Automated countdown timers with custom sound effects and notification bar controls.
- **Dynamic Adaptive App Icons**: Includes light, dark, and material adaptive app icon themes.

### 📊 Progress Analytics & Body Metrics
- **Strength Curves & Estimated 1RM**: Track your 1-Rep Max progress across rep ranges over time.
- **Activity Heatmap Grid**: GitHub-style activity calendar displaying workout frequency and consistency.
- **Muscle Recovery Map**: Visual indication of trained muscles vs. fully recovered muscle groups.
- **Progress Timeline**: Track body weight, body measurements, and progress photos over time.

### 🌐 100% Localization & Multilingual Support
- **Full Bangla (বাংলা) Support**: 1-click language switcher in Settings. Every UI screen, 470+ exercise names, and step-by-step technique guides are fully localized in Bangla.
- **20+ Global Languages**: Complete support for English, Bangla, Spanish, German, French, Arabic, Hindi, Japanese, and more.

### 🔒 Complete Privacy & Data Ownership
- **100% Offline Storage**: All training data is stored locally in device storage.
- **Import & Export**: Support for CSV exports, PDF reports, ZIP backups, and imports from Hevy, Strong, Liftosaur, FitNotes, and JEFIT.

---

## 🛠️ Tech Stack & Architecture

```
Fitora Project Architecture
├── Frontend: Flutter (Dart) with Material 3 & Phosphor Icons
├── State Management: Reactive Signals / Listenable Store (fit_state.dart)
├── Local AI Engine: Native Kotlin NDK + C++ llama.cpp GGUF runner
├── IPC Bridge: MethodChannel ('fitora/ai_coach') for token streaming
├── Localization: Flutter L10n (catalog_bn.dart, app_bn.arb)
└── Native Platforms: Android (Kotlin), iOS (Swift), Wear OS
```

---

## 🚀 Building & Running from Source

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.24+ recommended)
- [Android Studio](https://developer.android.com/studio) / Android NDK 25+
- Java JDK 17+

### Commands

```bash
# 1. Clone the repository
git clone https://github.com/itamadersomajinc/fitora.git
cd fitora

# 2. Get dependencies
flutter pub get

# 3. Generate localized strings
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
<sub>Built with ❤️ by <b>IT Amadersomaj Inc.</b></sub>
</div>
