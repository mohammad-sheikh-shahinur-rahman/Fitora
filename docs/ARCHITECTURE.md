# Fitora Architecture

Fitora is an offline-first fitness platform made of four cooperating pieces:

1. **Flutter app** (`lib/`) for Android, Wear OS surfaces, home widgets, and web builds.
2. **Native Android bridges** (`android/`) that expose platform capabilities through MethodChannels.
3. **Wear OS companion** (`wear/`) and synchronization helpers (`packages/sync/`).
4. **Self-hosted Dart server** (`server/`) for optional multi-device/browser access.

All training data stays on-device by default. The app has no cloud account, analytics, or ad SDK.

## High-Level Overview

```mermaid
flowchart TB
    subgraph UI["Flutter UI Layer (lib/)"]
        Screens["Screens & Widgets<br/>Material 3 · Phosphor Icons"]
        L10n["Localization (ARB + Catalogs)<br/>22 locales · Bangla + English AI"]
    end

    subgraph State["Application State (lib/state/)"]
        FitState["FitState singleton (`fit`)<br/>workout, routines, history, stats,<br/>profile, nutrition, settings"]
        Stores["LocalStore<br/>SharedPreferences (`gymmane_v1`)"]
    end

    subgraph Services["Services Layer (lib/services/)"]
        ImportExport["Import / Export<br/>ZIP backups · CSV · PDF · Hevy/Strong/<br/>Liftosaur/FitNotes/JEFIT"]
        Reminders["Reminders & Cues<br/>rest alarms · notifications · widgets · NFC"]
        AiService["AiCoachService<br/>chat state · model download"]
        ServerLink["Server Link<br/>optional self-hosted sync"]
    end

    subgraph Platform["Native Platform"]
        Android["Android (Kotlin)<br/>AiCoachEngine · DownloadManager ·<br/>widgets · tiles · Health · Wear"]
        Llama["llama.cpp / NDK<br/>GGUF inference"]
        Wear["Wear OS Companion"]
    end

    Server["Self-Hosted Server (server/)<br/>Dart HTTP · media · backups · sync"]

    Screens --> FitState
    L10n --> Screens
    FitState --> Stores
    Screens --> Services
    Services --> FitState
    AiService -->|MethodChannel `fitora/ai_coach`| Android
    Android --> Llama
    ServerLink -.->|optional| Server
    Wear <-->|sync| Android
    ImportExport --> FitState
```

## App Layers

| Directory | Responsibility |
| --- | --- |
| `lib/app/` | `MaterialApp` setup, shell, bottom navigation, desktop/web layout |
| `lib/models/` | Plain data models: workouts, routines, nutrition, measures, recovery, reports, etc. |
| `lib/state/` | `FitState` split by feature (`workout_state`, `stats_state`, `nutrition_state`, …) |
| `lib/screens/` | Feature screens; `screens/nutrition/` contains nutrition sub-screens |
| `lib/widgets/` | Shared UI kit, charts, body map, timers, sheets, media pickers |
| `lib/services/` | Storage, backup/import, PDF/CSV reports, alarms, voice, widgets, NFC, server transport, AI coach |
| `lib/catalog/` | Exercise database, body-map SVG paths, programs, awards, merged IDs |
| `lib/l10n/` | ARB files, generated `AppLocalizations`, and exercise name/step catalogs for all 22 locales |
| `lib/wear/` | Wear OS UI and sync bridge |
| `packages/sync/` | Shared synchronization logic used by app and server |
| `server/` | Self-hosted Dart server (state store, media store, phone sync, web pages) |
| `wear/` | Wear OS packaging and install/sync scripts |
| `selfhost/` | Docker Compose, Proxmox, NAS, Unraid installers and templates |

## Data & Storage

- **Primary store:** `SharedPreferences` serialized under the `gymmane_v1` key (kept for backward compatibility after the Fitora rebrand).
- **Media:** progress photos, exercise media, and cutout stickers are stored in app-private directories; ZIP backups include them.
- **Backups:** versioned ZIP archives can be exported/imported locally; auto-backup reminders and complete backup round-trip logic are covered by tests.
- **No network permission requirement for core features.** Model downloads and optional self-hosted sync use explicit user actions.

## Local AI Pipeline

```mermaid
sequenceDiagram
    participant User
    participant UI as AiCoachScreen
    participant Svc as AiCoachService
    participant Ctx as AiContextBuilder
    participant Native as AiCoachEngine (Kotlin)
    participant LLM as llama.cpp (GGUF)

    User->>UI: Ask a fitness question
    UI->>Svc: sendMessage(text)
    Svc->>Ctx: buildSystemPrompt()
    Ctx-->>Svc: workout history, streak, body stats,<br/>catalog context
    Svc->>Native: MethodChannel generateStream(prompt, systemPrompt, model)
    Native->>LLM: run inference on local GGUF file
    loop Streaming tokens
        LLM-->>Native: token
        Native-->>UI: onToken(token)
        UI->>UI: update chat bubble
    end
    Native-->>UI: onComplete
```

- Model selection and download URLs are documented in [AI_MODELS.md](AI_MODELS.md).
- Inference runs off the UI thread in `AiCoachEngine` via an executor; cancellation is supported.
- If no model file is present, a local fallback responder provides basic guidance until the user downloads a model.

## Import & Export

Supported workflows include:

- **Import:** Fitora/GymMane ZIP backups, Hevy, Strong, StrongLifts, Liftosaur, FitNotes, JEFIT, Garmin, Lyfta, openGym, and generic CSV formats.
- **Export:** CSV summaries, PDF reports, share cards, routines/plans, and full ZIP backups with media.

Import parsers normalize dates, units (kg/lb), and exercise names against the built-in catalog and aliases. Timezone edge cases (e.g. JEFIT epoch timestamps crossing local midnight) are handled explicitly.

## Localization

- UI strings live in `lib/l10n/app_*.arb` and are compiled with `flutter gen-l10n`.
- All 22 locales have complete UI translations, including AI Coach, nutrition/Ramadan, and supplement strings.
- Exercise names and steps for all 471 exercises are translated in `lib/l10n/catalog_*.dart` and wired through `catalogName` / `catalogSteps` for every locale, with English fallback for unknown languages.

## Self-Hosted Server (Optional)

- Dart server in `server/` serving a browser UI and phone sync endpoints.
- State is stored in a data directory with revision-based conflict checks and daily backups of previous state.
- Multi-user support via `GYMMANE_PEOPLE`; password sessions and rate limiting are covered by server tests.
- Deployed via Docker (`Dockerfile`, `compose.yaml`) or native installers in `selfhost/`.

## Build & Release Flow

```mermaid
flowchart LR
    PR["Pull request / push"] --> CI["GitHub Actions<br/>flutter analyze · flutter test · server tests"]
    CI --> APK["Build split APKs<br/>arm64-v8a · armeabi-v7a · x86_64"]
    Tag["Tag `v*`"] --> Release["Release workflow<br/>tests · APKs · SHA256SUMS.txt"]
    Release --> GH["GitHub Release"]
```

- Flutter version pinned in CI: `3.41.9`.
- Release artifacts are split per ABI and accompanied by `SHA256SUMS.txt`.
- Optional release signing uses repository secrets (`KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_PASSWORD`, `KEY_ALIAS`); without them, local release builds fall back to the debug keystore.
