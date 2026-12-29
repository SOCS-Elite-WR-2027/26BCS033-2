# SnakeSafe Implementation Plan

## Goal

Build an offline-first Flutter mobile application (**SnakeSafe**) that helps users who encounter a snake:

- Upload or select a photo (with optional visual trait refinement) to learn whether a snake is **venomous or non-venomous**.
- Receive immediate **safety instructions** tailored to the identification and risk level.
- Access offline **snakebite first-aid guidance** (Do's, Don'ts, and step-by-step emergency actions).
- Find and contact the **nearest licensed snake rescuer**.

When opened, the app presents a clear Material 3 dashboard with emergency quick actions, 4-tab bottom navigation, recent sightings, and light/dark themes.

## Screens

- **Home**: Emergency quick actions (Identify Snake, Bite First-Aid, Call Rescuer), safety banner, and recent identification sightings.
- **Identify**: Photo upload/picker, offline species & venom classification, risk badge, and tailored safety instructions.
- **Rescuers**: Searchable directory of licensed snake rescuers sorted by distance with availability status and one-tap call/SMS actions.
- **First Aid**: Offline step-by-step snakebite emergency protocol, Do's & Don'ts, and quick-dial emergency helpline card.
- **History & Settings**: Saved sighting history with delete support, light/dark theme toggle, region/emergency number settings, and data reset.

## Bottom Navigation

- Home
- Identify
- Rescuers
- First Aid

## Data Model and Offline Persistence

- `SnakeSpecies`: `id`, `commonName`, `scientificName`, `isVenomous`, `riskLevel`, `identifyingTraits`, `safetyInstructions`, `region`.
- `IdentificationRecord`: `id`, `imagePath`, `speciesId`, `speciesName`, `isVenomous`, `confidenceLabel`, `notes`, `createdAt`.
- `RescuerContact`: `id`, `name`, `licenseNumber`, `area`, `distanceKm`, `phone`, `isAvailable`, `specialties`.
- `AppPreferences`: `themeMode`, `emergencyNumber`, `userRegion`.
- Persist local sighting records and user preferences in `SharedPreferences` using JSON encoding, paired with bundled offline species and rescuer datasets so core features work without network connectivity or login.

## Theme and Folder Structure

- Material 3 with light and dark `ThemeData`, deep forest green seed color (`#1B5E20`), semantic status colors (crimson red for venomous/emergency, amber for caution, green/teal for non-venomous), and accessible contrast.
- `lib/main.dart`: App startup and state/theme initialization.
- `lib/app.dart`: Root `MaterialApp` and 4-tab navigation shell.
- `lib/theme/`: Light/dark `ThemeData` and semantic color tokens.
- `lib/models/`: `SnakeSpecies`, `IdentificationRecord`, `RescuerContact`, and `AppPreferences`.
- `lib/data/`: Bundled offline species catalog, first-aid steps, and licensed rescuer directory.
- `lib/services/`: Offline identification matcher and `SharedPreferences` persistence service.
- `lib/providers/`: App state and change-notification controllers.
- `lib/screens/`: Home, Identify, Rescuers, First Aid, History, and Settings screens.
- `lib/widgets/`: Reusable emergency cards, species result panels, rescuer tiles, and status badges.
- `lib/utils/`: Formatting, distance/filtering, and validation helpers.

## Milestones

| Milestone | Deliverable |
|---|---|
| M1 | Flutter project in `Source-Code/`, app shell, 4-tab bottom navigation, and complete light/dark Material 3 theme foundation. |
| M2 | Offline snake species catalog, photo upload/picker UI, and venomous/non-venomous identification with safety instructions. |
| M3 | Licensed rescuer directory with search, availability filter, distance sorting, and quick-contact actions. |
| M4 | Bite first-aid guide with step-by-step emergency protocol, Do's & Don'ts, and emergency dial card. |
| M5 | Home dashboard with emergency quick actions, recent sightings, and offline `SharedPreferences` persistence. |
| M6 | Sighting history management, settings (theme switch, emergency number, reset), polish, and release verification. |

## Screenshots

- M1 -> `assets/screenshots/01-app-shell.png`
- M2 -> `assets/screenshots/02-identify.png`
- M3 -> `assets/screenshots/03-rescuers.png`
- M4 -> `assets/screenshots/04-first-aid.png`
- M5 -> `assets/screenshots/05-dashboard.png`
- M6 -> `assets/screenshots/06-settings.png`

## Verification

- Run `flutter analyze` (0 errors) and `flutter test` after every milestone.
- Add focused unit and widget tests for offline species matching, rescuer filtering/sorting, persistence, and navigation behavior.
- At the end (Step 5), run `flutter build apk --release` and `flutter build appbundle --release`, copying outputs to `apk/`.

## Risks and Open Questions

- Offline photo-based snake identification without a cloud ML backend relies on on-device image metadata/trait-assisted matching against the curated species catalog; the UI will clearly label results as decision-support guidance and advise contacting a licensed rescuer.
- Python is currently missing/broken on PATH (`WindowsApps\python.exe` alias), so `CHANGELOG.md` updates may be formatted directly per `SKILL.md` unless Python is installed.
- `adb` daemon could not start inside the sandbox (`tcp:5037`); Chrome/Web (`flutter run -d chrome --web-port=8080`) will be used for UI verification and screenshots, and Android device testing can run outside the sandbox.
