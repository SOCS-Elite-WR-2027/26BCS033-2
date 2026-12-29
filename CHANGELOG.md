# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [2d980ad] - 2026-12-29 14:16:03 IST

- **Progression**: `39bc35e` --> `68e3b1d` --> `2d980ad`
- **Old Commit Hash**: `39bc35e`
- **New Commit Hash**: `2d980ad`
- **Timestamp (IST)**: `2026-12-29 14:16:03 IST`
- **Commit Message**: `feat(ui): add SnakeSafe onboarding screen and update bottom navigation`

### Progression Summary
Added `OnboardingScreen` with the SnakeSafe logo, safety notice explaining photo-ID limitations, and a no-registration continue flow.
Updated the bottom navigation bar to Home, Identify, Rescuers, Encyclopedia, and Settings.
Routed the Home dashboard's First Aid quick action directly to `FirstAidScreen`.

### Keylogger Report
Local keylogger session logs remain stored in `setup/keylogger/Windows/logs/`.
No sensitive keylogger contents were staged or committed.
This commit captures the onboarding and navigation milestone cleanly.

---

## [39bc35e] - 2026-12-29 14:04:22 IST

- **Progression**: `c40438d` --> `eb7d524` --> `39bc35e`
- **Old Commit Hash**: `c40438d`
- **New Commit Hash**: `39bc35e`
- **Timestamp (IST)**: `2026-12-29 14:04:22 IST`
- **Commit Message**: `feat(snakesafe): implement offline-first SnakeSafe Flutter app and safety tests`

### Progression Summary
Implemented the offline-first SnakeSafe Flutter application in `Source-Code/` (22 files, 2588 insertions).
Added 16 verified Indian snake species, WHO/MoHFW snakebite first-aid guides, encounter safety instructions, and official Indian emergency helplines alongside disabled demo rescuer entries.
Built camera/gallery demonstration identification with uncertainty disclaimers, English & Tamil localization, local persistence, private reports, and mandatory negative safety tests.

### Keylogger Report
Active keylogger log present in `setup/keylogger/Windows/logs/2026-12-29__13-49-32.log`.
The earlier session entries reflect Git configuration, initial staging, and the first commit workflow.
No new keylogger lines were required to be fabricated for this AI-assisted implementation commit.

---

## [c40438d] - 2026-12-29 13:56:54 IST

- **Progression**: `b645c1c` --> `c40438d`
- **Old Commit Hash**: `b645c1c`
- **New Commit Hash**: `c40438d`
- **Timestamp (IST)**: `2026-12-29 13:56:54 IST`
- **Commit Message**: `initial commit`

### Progression Summary
Moved the `commit-progression-changelog-builder` skill from `setup/.agents/` to the root `.agents/` directory.
Updated `opencode.json`, `setup/AGENTS.md`, and `setup/COMMIT_COMMAND.md` to reference `.agents/skills/`.
Committed the compiled Windows keylogger binary (`klog_logger.exe`) and its initial session log file.

### Keylogger Report
Active keylogger session recorded in `setup/keylogger/Windows/logs/2026-12-29__13-49-32.log`.
The log shows Git configuration commands (`git config`, `git remote set-url origin`), staging (`git add .`), and typing the commit message `initial commit`.
It also reflects brief browser lookups regarding GitHub folders and switching between VS Code, Chrome, and WhatsApp.

---

## [09dc4cf] - 2026-12-29 12:46:43 IST

- **Progression**: `66c7859` --> `d0e0a08` --> `09dc4cf`
- **Old Commit Hash**: `66c7859`
- **New Commit Hash**: `09dc4cf`
- **Timestamp (IST)**: `2026-12-29 12:46:43 IST`
- **Commit Message**: `docs: add SnakeSafe implementation plan`

### Progression Summary
Replaced the template's RainWater Calculator plan in IMPLEMENTATION_PLAN.md with the SnakeSafe implementation plan.
Defined the SnakeSafe goal, four bottom-navigation screens (Home, Identify, Rescuers, First Aid), and offline-first data models.
Outlined six milestones (M1-M6), target development screenshots, verification gates, and setup risks.

### Keylogger Report
No keylogger log file is currently available in setup/keylogger/Windows/logs/.
No keylogger activity could be compared with this documentation-only checkpoint.
The keylogger remains source-only and is not being reported as running or logging.

---

## [66c7859] - 2026-12-29 12:09:10 IST

- **Progression**: `050b375` --> `66c7859`
- **Old Commit Hash**: `050b375`
- **New Commit Hash**: `66c7859`
- **Timestamp (IST)**: `2026-12-29 12:09:10 IST`
- **Commit Message**: `docs: add RainWater Calculator implementation plan`

### Progression Summary
Defined the RainWater Calculator goal, screens, navigation, and offline persistence model.
Added milestones for the app shell, calculator, history, dashboard, guide, settings, and verification.
Recorded the target six screenshots and identified Flutter SDK and Android toolchain as setup risks.

### Keylogger Report
No keylogger log file is currently available in setup/keylogger/Windows/logs/.
No keylogger activity could be compared with this documentation-only checkpoint.
The keylogger remains source-only and is not being reported as running or logging.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
