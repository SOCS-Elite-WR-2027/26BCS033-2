# SnakeSafe

**SnakeSafe** is an offline-first Flutter Android application designed to help users respond safely during snake encounters and suspected snakebites. It provides photograph-based identification guidance (demonstration mode), a searchable offline Indian snake encyclopedia, environment-specific encounter safety instructions, WHO & Indian MoHFW snakebite first-aid guidance, and an authorized wildlife rescuer directory.

> **Critical Safety Disclaimer:** SnakeSafe is an educational and decision-support tool — **not** a medical diagnostic device or a definitive biological identifier. Photographs cannot establish whether a snake is safe. Always maintain a safe distance, never approach, capture, handle, or kill any snake, and call **112 / 108** immediately for any suspected snakebite.

---

## Key Features

- **Onboarding & No-Registration Access:** Introduces SnakeSafe's capabilities and photo-identification limitations without requiring login or account creation.
- **Snake Identification (Demonstration Mode):**
  - Camera and gallery photo selection via `image_picker` with format and size validation.
  - Clear **DEMO RESULT — NOT VERIFIED** labels and conservative uncertainty warnings.
  - Automatic saving to local identification history.
- **Offline Indian Snake Encyclopedia (16 Species):**
  - Covers medically significant venomous (*Naja naja*, *Bungarus caeruleus*, *Daboia russelii*, *Echis carinatus*, *Ophiophagus hannah*, *Craspedocephalus malabaricus*, *Hypnale hypnale*), mildly venomous, and non-venomous Indian snake species.
  - Includes common names, Tamil names, scientific names, venom classifications, habitats, distribution, identifying traits, safety instructions, educational notes, and source references.
  - Supports search, category filter chips, and offline bookmarks.
- **Encounter Safety Guidance (Offline):** Step-by-step advice for encounters inside **Houses**, **Gardens & Yards**, **Agricultural Areas**, and **Public Spaces**.
- **Snakebite First-Aid Module (Offline):**
  - Clear **DO** and **DO NOT** emergency actions based on WHO and Indian MoHFW guidelines.
  - Explicitly warns against cutting wounds, sucking venom, tourniquets, ice, traditional remedies, or delaying hospital care to identify the snake.
  - Confirmation-gated dialer shortcuts for official Indian emergency numbers (`112` and `108`).
- **Authorized Rescuer Directory:**
  - Includes verified official public helplines (`112`, `108`, Tamil Nadu Forest Department `1800-425-3333`).
  - Fictional demonstration entries are clearly labelled and have contact actions **disabled**.
  - Supports search, saved contacts, and approximate Haversine distance sorting (when location consent is enabled).
- **Identification History & Private Encounter Reports:** Stored locally on-device using `SharedPreferences` (never uploaded to external servers).
- **English & Tamil Localization:** Built-in EN / தமிழ் (`ta`) language switcher and Material 3 light/dark themes.
- **Privacy Controls:** Explicit consent toggle for approximate location usage and a one-tap option to clear all saved local data.

---

## Project Structure

```text
Common-Template/
├── Source-Code/                   # Flutter application root
│   ├── android/                   # Android Gradle project (com.snakesafe.app.snakesafe)
│   ├── lib/
│   │   ├── data/                  # Offline species catalog, safety guides, rescuer data
│   │   ├── l10n/                  # English & Tamil localization
│   │   ├── models/                # Data models with safety safeguards
│   │   ├── providers/             # AppState (ChangeNotifier)
│   │   ├── screens/               # Onboarding, Home, Identify, Encyclopedia, Rescuers, First Aid, History, Reports, Settings
│   │   ├── services/              # SharedPreferences local persistence
│   │   ├── theme/                 # Material 3 light & dark themes
│   │   ├── utils/                 # Haversine distance & image validation
│   │   └── main.dart              # Entry point & 5-tab navigation shell
│   ├── test/
│   │   └── snakesafe_safety_test.dart  # Unit & mandatory negative safety tests
│   └── pubspec.yaml
├── apk/
│   └── SnakeSafe.apk              # Verified release APK (~50.4 MB)
├── assets/
│   └── screenshots/               # App screenshots
├── .agents/                       # Institutional commit-progression-changelog-builder skill
├── setup/                         # AGENTS.md, COMMIT_COMMAND.md, Windows keylogger
├── CHANGELOG.md                   # Commit-by-commit progression log
└── opencode.json                  # OpenCode skill & command wiring
```

---

## Tech Stack

- **Framework:** Flutter (Material 3, light & dark themes)
- **Language:** Dart (`>=3.2.0 <4.0.0`)
- **Packages:** `flutter_localizations`, `intl ^0.20.3`, `shared_preferences`, `image_picker`, `url_launcher`, `geolocator`, `cupertino_icons`
- **Target Platform:** Android (`com.snakesafe.app.snakesafe`) — release APK built and verified

---

## Setup & Running Locally

### Prerequisites
- Flutter SDK
- Android SDK & JDK 17 (for Android builds)
- Git

### Run in Chrome (quick laptop preview)
```powershell
cd Source-Code
flutter pub get
flutter run -d chrome
```

### Run on Android Device / Emulator
```powershell
cd Source-Code
flutter pub get
flutter run
```

### Run Static Analysis & Tests
```powershell
cd Source-Code
flutter analyze
flutter test
```

### Build Release APK
If `flutter build apk --release` hits the known JDK 17 + Android Lint bug in `image_picker_android:lintVitalAnalyzeRelease`, build with Gradle directly skipping that task:
```powershell
cd Source-Code\android
.\gradlew.bat assembleRelease -x lintVitalAnalyzeRelease
cd ..
copy build\app\outputs\flutter-apk\app-release.apk ..\apk\SnakeSafe.apk
```

The verified release APK is located at `apk/SnakeSafe.apk` (`52,866,327` bytes / ~50.4 MB).

---

## Information Sources

- Whitaker, R. & Captain, A. — *Snakes of India: The Field Guide*
- World Health Organization (WHO) — *Guidelines for the Management of Snakebites* (SEAR)
- Ministry of Health & Family Welfare (MoHFW), Government of India — *Standard Treatment Guidelines*
- Wildlife Protection Act, 1972 (India) & IUCN Red List

---

## Known Limitations

- **Identification Mode:** Currently operates in **demonstration mode** using optional visual traits and sample logic — it does not yet connect to a trained cloud/on-device ML classifier.
- **Rescuer Directory:** Verified entries currently cover official public Indian helplines (`112`, `108`, `1800-425-3333`); regional sample entries are marked as disabled demonstration records.
- **Release Signing:** Built with debug signing keys for local/institutional testing; configure a release keystore before Play Store publication.
- **iOS:** Requires macOS + Xcode (or cloud CI such as Codemagic / GitHub Actions `macos-latest`) to compile `.ipa` builds.

---

## Release & Repository

- **Repository:** `https://github.com/SOCS-Elite-WR-2027/26BCS033`
- **Branch:** `main`
- **Changelog:** See [CHANGELOG.md](CHANGELOG.md) for the commit-by-commit progression history.
