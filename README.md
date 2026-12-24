# Edge AI Collections

Links to the official sample and starter repos for the on-device AI SDKs that Apple and Google ship,
plus community projects that are worth running. This list follows the article
[Fun with Core AI, 9 years later](https://ondeviceconsulting.com/blog/fun-with-core-ai-9-years-later/).

To clone the samples, run `./scripts/clone.sh` (see [Run the samples locally](#run-the-samples-locally)).

Star counts and dates were checked on 24 December 2026.

---

## Apple

### Core AI (replaces Core ML)

| Repo | What it is | Try this first |
| --- | --- | --- |
| [apple/coreai-models](https://github.com/apple/coreai-models) | Model export recipes, Python primitives and Swift runtime utilities. This is the "coreai-models" repo that the article's comparison table names. | [`models/`](https://github.com/apple/coreai-models/tree/main/models): Gemma 4, Gemma 3n, Qwen 3, Whisper, SAM 3 (the WWDC demo model), Depth Anything, YOLO, CLIP, FLUX.2 |
| [apple/coreai-torch](https://github.com/apple/coreai-torch) | `coreai_torch`: converts PyTorch (`torch.export`) models to Core AI IR. Supports composite ops, custom op lowerings and inline Metal kernels. | [`docs/`](https://github.com/apple/coreai-torch/tree/main/docs) |
| [apple/coreai-optimization](https://github.com/apple/coreai-optimization) | `coreai-opt`: compression and optimization of PyTorch models for Core AI on Apple silicon. | [`docs/`](https://github.com/apple/coreai-optimization/tree/main/docs) |
| [apple/coremltools](https://github.com/apple/coremltools) | Legacy Core ML conversion tools. Use it to compare with the 2017 "Fun with CoreML" workflow. | — |

Docs and videos: [Core AI docs](https://developer.apple.com/documentation/CoreAI) ·
[WWDC26: Meet Core AI](https://developer.apple.com/videos/play/wwdc2026/324) ·
[WWDC26: authoring session](https://developer.apple.com/videos/play/wwdc2026/325)

### Foundation Models (the Apple Intelligence on-device model)

| Repo | What it is | Try this first |
| --- | --- | --- |
| [apple/foundation-models-utilities](https://github.com/apple/foundation-models-utilities) | Apple's emerging and experimental patterns for the Foundation Models framework (Swift package). | [`Sources/`](https://github.com/apple/foundation-models-utilities/tree/main/Sources) |
| [apple/python-apple-fm-sdk](https://github.com/apple/python-apple-fm-sdk) | Python bindings to the on-device model. This is the fastest way to try it from a Mac terminal. | [`examples/`](https://github.com/apple/python-apple-fm-sdk/tree/main/examples): simple inference, streaming, transcripts |

Docs: [Foundation Models docs](https://developer.apple.com/documentation/FoundationModels)

> Apple publishes most of its Xcode sample projects on developer.apple.com, not on GitHub. Look for the
> "Download" button on the documentation pages above.

---

## Google

### LiteRT (formerly TensorFlow Lite)

| Repo | What it is | Try this first |
| --- | --- | --- |
| [google-ai-edge/LiteRT](https://github.com/google-ai-edge/LiteRT) | The runtime: conversion, runtime and optimization for CPU, GPU and NPU. | — |
| [google-ai-edge/litert-samples](https://github.com/google-ai-edge/litert-samples) | Official LiteRT and LiteRT-LM sample apps, model recipes and agent skills. | [`samples/litert/`](https://github.com/google-ai-edge/litert-samples/tree/main/samples/litert): image segmentation, speech recognition, text-to-speech, voicemail summary. [`samples/platforms/`](https://github.com/google-ai-edge/litert-samples/tree/main/samples/platforms): Android, iOS, Qualcomm, Raspberry Pi |
| [google-ai-edge/litert-torch](https://github.com/google-ai-edge/litert-torch) | PyTorch to LiteRT conversion (formerly `ai-edge-torch`). | — |
| [google-ai-edge/model-explorer](https://github.com/google-ai-edge/model-explorer) | Graph visualizer and debugger for `.tflite` and other models. | — |

Blogs: [LiteRT, the universal framework](https://developers.googleblog.com/litert-the-universal-framework-for-on-device-ai/) ·
[LiteRT and NPU](https://developers.googleblog.com/building-real-world-on-device-ai-with-litert-and-npu/)

### ML Drift (GPU engine inside LiteRT)

| Repo | What it is |
| --- | --- |
| [google-ai-edge/ml-drift](https://github.com/google-ai-edge/ml-drift) | GPU inference engine (OpenCL, OpenGL ES, Metal, WebGPU). Apache 2.0. |

Blog and paper: [ML Drift announcement](https://developers.googleblog.com/ml-drift-next-gen-gpu-aiml-inference-at-the-edge/) ·
[arXiv 2505.00232](https://arxiv.org/abs/2505.00232)

### LiteRT-LM (LLMs on LiteRT, runtime for Gemma 4)

| Repo | What it is | Try this first |
| --- | --- | --- |
| [google-ai-edge/LiteRT-LM](https://github.com/google-ai-edge/LiteRT-LM) | LLM inference framework with Kotlin, Swift, Python, JS, Rust and C APIs. | [`samples/ios_and_mac/`](https://github.com/google-ai-edge/LiteRT-LM/tree/main/samples), [`colabs/`](https://github.com/google-ai-edge/LiteRT-LM/tree/main/colabs) |
| [google-ai-edge/litert-samples → litert_lm](https://github.com/google-ai-edge/litert-samples/tree/main/samples/litert_lm) | LLM sample apps. | `chat`, `voice_assistant`, `receipt_to_json`, `offline_planner`, `picture_questions` |
| [google-ai-edge/gallery](https://github.com/google-ai-edge/gallery) | Google AI Edge Gallery app. Runs Gemma and other models on your phone. This is the best first demo. | Install the APK from Releases |

Blog: [Fast on-device GenAI with LiteRT-LM](https://developers.googleblog.com/blazing-fast-on-device-genai-with-litert-lm/)

### Gemini Nano and ML Kit GenAI

| Repo | What it is | Try this first |
| --- | --- | --- |
| [android/ai-samples](https://github.com/android/ai-samples) | Official Android AI sample catalog. | [`genai-summarization`](https://github.com/android/ai-samples/tree/main/ai-sample-catalog/samples/genai-summarization), [`genai-writing-assistance`](https://github.com/android/ai-samples/tree/main/ai-sample-catalog/samples/genai-writing-assistance), [`genai-image-description`](https://github.com/android/ai-samples/tree/main/ai-sample-catalog/samples/genai-image-description), [`gemini-hybrid`](https://github.com/android/ai-samples/tree/main/ai-sample-catalog/samples/gemini-hybrid) (on-device and cloud) |
| [googlesamples/mlkit](https://github.com/googlesamples/mlkit) | ML Kit samples for Android and iOS. | [`android/genai/`](https://github.com/googlesamples/mlkit/tree/master/android/genai) |
| [firebase/quickstart-android](https://github.com/firebase/quickstart-android) | Firebase AI Logic samples (the safe way to call cloud models). | `firebase-ai/` |

Docs: [Gemini Nano](https://developer.android.com/ai/gemini-nano)

### ADK for Android (Agent Development Kit, Kotlin)

| Repo | What it is | Try this first |
| --- | --- | --- |
| [google/adk-kotlin](https://github.com/google/adk-kotlin) | ADK for Kotlin and Android, with `litertlm` and `mlkit` integrations for on-device models. | [`examples/demos/android-on-device/`](https://github.com/google/adk-kotlin/tree/main/examples/demos/android-on-device), [`examples/android/`](https://github.com/google/adk-kotlin/tree/main/examples/android) |
| [google/adk-samples](https://github.com/google/adk-samples) | Agent recipes and reference patterns (mostly server-side). | — |
| [google/adk-python](https://github.com/google/adk-python) | The Python ADK, for comparison. | — |

Docs: [ADK for Android](https://developer.android.com/ai/adk) ·
[ADK Kotlin 0.1.0 announcement](https://developers.googleblog.com/adk-kotlin-android-building-ai-agents/)

---

## Community projects

### Shubham Saboo

| Repo | Why it is here |
| --- | --- |
| [Shubhamsaboo/awesome-llm-apps](https://github.com/Shubhamsaboo/awesome-llm-apps) | More than 100 agent and RAG apps (about 149k stars). |
| ↳ [google_adk_crash_course](https://github.com/Shubhamsaboo/awesome-llm-apps/tree/main/ai_agent_framework_crash_course/google_adk_crash_course) | Eight-step ADK tutorial: starter agent, tools, memory, callbacks, plugins, multi-agent. A good way to learn ADK concepts before you use ADK for Android. |
| ↳ [agentic_rag_embedding_gemma](https://github.com/Shubhamsaboo/awesome-llm-apps/tree/main/rag_tutorials/agentic_rag_embedding_gemma) | Local RAG with EmbeddingGemma. |
| ↳ [local_hybrid_search_rag](https://github.com/Shubhamsaboo/awesome-llm-apps/tree/main/rag_tutorials/local_hybrid_search_rag) | Fully local hybrid-search RAG. |
| ↳ [qwen_local_rag](https://github.com/Shubhamsaboo/awesome-llm-apps/tree/main/rag_tutorials/qwen_local_rag) | Local RAG with Qwen. |

### Apple Foundation Models

| Repo | Why it is here |
| --- | --- |
| [rudrankriyam/Foundation-Models-Framework-Lab](https://github.com/rudrankriyam/Foundation-Models-Framework-Lab) | The most complete hands-on lab for building, testing and evaluating Foundation Models apps. |
| [rudrankriyam/Foundation-Models-Framework-CLI](https://github.com/rudrankriyam/Foundation-Models-Framework-CLI) | Command-line tool for the on-device model. |
| [rryam/FoundationModelsKit](https://github.com/rryam/FoundationModelsKit) | Runtime checks, schema utilities, token accounting and tools. |
| [huggingface/AnyLanguageModel](https://github.com/huggingface/AnyLanguageModel) | Drop-in Foundation Models API with other providers (MLX, llama.cpp, cloud). This is the `LanguageModel` plug-in idea from the article. |
| [IvanCampos/Foundation-Models-Playgrounds](https://github.com/IvanCampos/Foundation-Models-Playgrounds) | Small Xcode playgrounds, one feature each. |
| [PallavAg/Apple-Intelligence-Chat](https://github.com/PallavAg/Apple-Intelligence-Chat) | Minimal chat app. |

### Android, LiteRT-LM and Gemma

| Repo | Why it is here |
| --- | --- |
| [fikrikarim/parlor](https://github.com/fikrikarim/parlor) | Real-time multimodal on-device assistant with LiteRT-LM. |
| [NightMean/OlliteRT](https://github.com/NightMean/OlliteRT) | Turns an Android phone into an OpenAI-compatible local LLM server. |
| [dineshsoudagar/local-llms-on-android](https://github.com/dineshsoudagar/local-llms-on-android) | Gemma 4, Qwen and Llama on Android, with LiteRT, ONNX Runtime and GGUF compared in one app. |
| [jegly/Box](https://github.com/jegly/Box) | Offline client-side AI suite for Android. |

### Cross-platform and benchmarks

| Repo | Why it is here |
| --- | --- |
| [john-rocky/apple-silicon-llm-bench](https://github.com/john-rocky/apple-silicon-llm-bench) | Same model and harness on Core AI, MLX, llama.cpp, LiteRT-LM and Core ML. This is the head-to-head test that the article does not do. |
| [argmaxinc/argmax-oss-swift](https://github.com/argmaxinc/argmax-oss-swift) | WhisperKit, Argmax's on-device speech-to-text (the article cites Argmax's NPU results). |
| [ml-explore/mlx-swift-examples](https://github.com/ml-explore/mlx-swift-examples) | MLX on iOS and macOS, an alternative to Core AI. |
| [huggingface/swift-transformers](https://github.com/huggingface/swift-transformers) | Tokenizers and Hub downloads for Swift apps. |
| [GijungKim/expo-local-llm](https://github.com/GijungKim/expo-local-llm) | One React Native API over Foundation Models (iOS) and Gemini Nano (Android). |

---

## Run the samples locally

```sh
./scripts/clone.sh            # list the groups
./scripts/clone.sh apple      # clone the Apple repos into ./samples/apple
./scripts/clone.sh all        # clone everything
```

The script makes shallow clones (`--depth 1`) into `samples/`, which git ignores. If you run it again,
it pulls the latest changes.

What you need:

- **Core AI and Foundation Models:** a Mac with Apple silicon and the latest Xcode and macOS, with
  Apple Intelligence turned on. The Python tools use [uv](https://docs.astral.sh/uv/).
- **LiteRT, LiteRT-LM, ML Kit and ADK:** Android Studio and a physical device. Gemini Nano needs a
  device that supports AICore. Model downloads for LiteRT-LM and the Gallery come from Hugging Face or Kaggle.
