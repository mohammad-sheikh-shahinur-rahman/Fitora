# AI Models & On-Device Engine

Fitora's AI coach runs entirely on-device using quantized **GGUF** models with a native `llama.cpp` runner. No cloud endpoint, API key, or account is involved.

## Models

| Model | Best for | Approx. size | Download URL |
| --- | --- | --- | --- |
| `Qwen2.5-0.5B` | Devices with less RAM (recommended below 5.5 GB total RAM) | ~0.4 GB | `https://huggingface.co/Qwen/Qwen2.5-0.5B-Instruct-GGUF/resolve/main/qwen2.5-0.5b-instruct-q4_k_m.gguf` |
| `Qwen2.5-1.5B` | Devices with 6 GB+ RAM (deeper reasoning) | ~1 GB | `https://huggingface.co/Qwen/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/qwen2.5-1.5b-instruct-q4_k_m.gguf` |

Both models use the `Q4_K_M` quantization format.

## Device Storage

Models are stored inside the app's private files directory:

```
<app files dir>/models/qwen2.5-0.5b-instruct-q4_k_m.gguf
<app files dir>/models/qwen2.5-1.5b-instruct-q4_k_m.gguf
```

A model is considered available when the file exists and is larger than 100 MB (`AiCoachEngine.isModelAvailable`).

## Recommendation Logic

`AiCoachEngine.recommendedModel` reads total device RAM:

- **≥ 5.5 GB** → `Qwen2.5-1.5B`
- **< 5.5 GB** → `Qwen2.5-0.5B`

The user can switch models manually from the in-app **Model Manager**.

## Download Flow

1. The user taps **Start Download** in the AI Coach screen.
2. Dart (`AiCoachService.downloadModel`) resolves the Hugging Face URL and calls the Android `fitora/ai_coach` MethodChannel.
3. Kotlin (`AiCoachEngine.startBackgroundDownload`) enqueues an Android `DownloadManager` request with a visible completion notification.
4. Dart polls `getDownloadProgress` to update the progress bar.
5. Once the GGUF file is saved, `generateStream` loads the model with `llama.cpp` and streams tokens back to Flutter.

## Inference & Privacy

- Inference runs on a background executor in `AiCoachEngine`, so the UI stays responsive.
- The prompt is grounded with on-device context built by `AiContextBuilder` (workout history, streak, body stats, exercise catalog).
- Tokens stream to Flutter via `onToken` callbacks over a `MethodChannel`.
- Generation can be cancelled at any time (`cancelGeneration`).
- If no model is downloaded yet, Fitora falls back to a built-in offline responder with basic guidance.

## Verification

You can verify downloaded model files against the checksums published by the model owner on Hugging Face before copying them to the app. Because models are fetched directly from `huggingface.co`, users on restricted networks may need to download the GGUF file on another device and transfer it manually.

## Notes for Contributors

- Default model names live in `lib/services/ai_coach_service.dart`, `android/app/src/main/kotlin/com/itamadersomajinc/fitora/AiCoachEngine.kt`, and `MainActivity.kt`. Keep Dart and Kotlin model identifiers in sync.
- User-facing model labels live in the `aiCoachModel*` ARB keys.
