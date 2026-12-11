# VisionAssist – Intelligent Assistive System

**Project ID:** HST-12  
**Domain:** Healthcare & Assistive Technologies  
**Platform:** Android (Flutter / Dart)

## About the Project

VisionAssist is an Android application designed to assist visually impaired individuals using AI and computer vision. The application combines real-time object detection, OCR, AI-based scene understanding, obstacle identification, and voice interaction to help users understand their surroundings.

## Key Features

- **Real-Time Object Detection:** Detects common objects around the user using YOLO / TensorFlow Lite.
- **OCR & Text Reading:** Reads printed text aloud using Google ML Kit and Text-to-Speech.
- **AI Scene Understanding:** Describes the user's surroundings using AI.
- **Obstacle Identification & Navigation:** Identifies potential obstacles on the left, center, and right.
- **Voice Assistant:** Provides audio feedback and supports hands-free voice commands.

## Technology Stack

- Flutter & Dart
- `camera` & `permission_handler`
- `tflite_flutter` (YOLO / TensorFlow Lite)
- `google_mlkit_text_recognition` (Google ML Kit)
- `http` (Scene Understanding API integration)
- `flutter_tts` & `speech_to_text`

## Project Structure

```text
TRINETRA/
├── android/
├── assets/
│   ├── models/
│   ├── images/
│   └── icons/
├── lib/
│   ├── main.dart
│   ├── app.dart
│   ├── core/
│   │   ├── constants/
│   │   │   └── app_constants.dart
│   │   ├── theme/
│   │   │   └── app_theme.dart
│   │   └── utils/
│   │       └── error_handler.dart
│   ├── features/
│   │   ├── home/
│   │   ├── camera/
│   │   ├── object_detection/
│   │   ├── ocr/
│   │   ├── scene_understanding/
│   │   ├── voice_assistant/
│   │   └── navigation/
│   └── shared/
│       ├── models/
│       │   └── assistant_response.dart
│       └── widgets/
│           └── accessible_button.dart
├── test/
│   └── widget_test.dart
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

## Four-Member Team Division

| Member | Branch | Owned Paths | Responsibility |
|---|---|---|---|
| Member 1 | `feature/flutter-camera` | `lib/features/home/`, `lib/features/camera/`, `lib/core/`, `lib/app.dart`, `lib/main.dart` | Flutter UI & Camera |
| Member 2 | `feature/object-detection` | `lib/features/object_detection/` | Object Detection & Obstacle Identification |
| Member 3 | `feature/ocr-scene` | `lib/features/ocr/`, `lib/features/scene_understanding/` | OCR & Scene Understanding |
| Member 4 | `feature/voice-assistant` | `lib/features/voice_assistant/`, `lib/features/navigation/` | Voice Assistant & Navigation |

## Installation & Running on Android

### Prerequisites

- Flutter SDK (Dart `>=3.5.0`)
- Android Studio / Android SDK (minimum Android API level 26 / Android 8.0)
- Physical Android device with USB debugging enabled (recommended for camera & speech testing)
- Git

### Setup

1. Clone the repository and enter the project directory:

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd TRINETRA
```

2. Install Flutter dependencies:

```bash
flutter pub get
```

3. Verify your environment:

```bash
flutter doctor
```

4. Check connected devices:

```bash
flutter devices
```

5. Run on a connected Android device:

```bash
flutter run
```

## Development Workflow

Each team member works on their assigned Git branch:

- `feature/flutter-camera`
- `feature/object-detection`
- `feature/ocr-scene`
- `feature/voice-assistant`

Commit and push changes regularly, and open a Pull Request before merging into `main`.

## Safety Notice

This is an experimental prototype and is not a replacement for a white cane, guide dog, or other certified mobility aid. All testing involving visually impaired users must be supervised.

---

**VisionAssist | HST-12 | Healthcare & Assistive Technologies**
