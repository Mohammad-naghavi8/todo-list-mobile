# UpTodo

A dark-mode task management and focus mobile application built with **Flutter** and **GetX**.

UpTodo is designed around a clean, fast daily workflow: capture tasks with due dates, priorities, categories, and sub-tasks, review your schedule on an interactive weekly calendar, stay distraction-free with a built-in focus timer, and customize the look and feel of the app.

---

## Features

- **Onboarding & Authentication Flow**
  - Animated launch screen, 3-step onboarding carousel, and welcome screen
  - Login and registration flows with live form validation, password strength feedback, and a biometric fingerprint verification sheet
- **Task Management (Index)**
  - Empty state, live search, time-based filters (`Today`, `Upcoming`, `All Tasks`), and priority sorting
  - Quick `Add Task` bottom sheet with custom calendar date picker, wheel time picker, 1–10 priority selector, and category picker
  - Dedicated task detail screen for editing titles, descriptions, schedules, categories, priorities, and interactive sub-tasks
  - Swipe-to-delete with undo support and collapsible completed tasks section
- **Custom Categories**
  - 10 built-in color-coded categories plus a `Create New Category` screen with live preview, 16-icon picker, and custom color palette
- **Weekly Calendar**
  - Sunday-to-Saturday week strip with task indicators per day, week navigation, quick `Today` jump, and `Today` / `Completed` segmented filtering
- **Focus Mode**
  - Circular countdown timer with quick session presets (`15m`, `25m`, `45m`, `60m`)
  - Interactive weekly focus overview chart (`This Week` / `Last Week`)
  - Application usage overview with per-app focus mute controls
- **Profile & Settings**
  - Live task completion counters (`Tasks left` / `Tasks done`), account name/password editing, and quick avatar style switcher
  - Dedicated settings screen with live app accent color switching, typography scale selection, language options, reminders/haptics toggles, and Google Calendar import flow

---

## Architecture & Engineering

The codebase follows a **Feature-First Layered Architecture** using **GetX** for state management, dependency injection, and named routing:

- **Screen-scoped `GetxController`s** registered lazily via route `Bindings`
- **Narrow reactive updates (`Obx`)** scoped to leaf widgets to avoid unnecessary rebuilds
- **Pure Dart domain entities & validators** kept independent of Flutter UI imports
- **Design tokens** centralized under `lib/core/theme/` (`AppColors`, `AppTypography`, `AppSpacing`, `AppRadius`, `AppTheme`)
- **Responsive & zero-overflow layouts** tested down to compact `320×568` viewports and scaled system fonts
- **Rendering performance**: `const` widget composition, lazy `SliverList` builders, and `RepaintBoundary` isolation on custom-painted graphics

### Project Structure

```text
lib/
├── main.dart
├── app/
│   ├── app.dart                  # GetMaterialApp, dark theme, route wiring
│   ├── di/                       # Initial dependency bindings
│   └── router/                   # Named routes & GetPage definitions
├── core/
│   ├── theme/                    # Colors, spacing, radius, typography, Material 3 theme
│   └── widgets/                  # Shared brand mark and button primitives
└── features/
    ├── onboarding/               # Intro, 3-step onboarding, Welcome screen
    ├── auth/                     # Login, Register, Fingerprint sheet, validators
    ├── tasks/                    # Index home, Add Task, Task Detail, Sub-Tasks, Categories
    ├── calendar/                 # Weekly schedule strip & daily task view
    ├── focus/                    # Focus timer, weekly overview chart, app usage
    ├── profile/                  # User profile, live task stats, account dialogs
    └── settings/                 # Accent color, typography, language, preferences, import
test/                             # Unit & widget tests mirroring lib/
```

---

## Getting Started

### Prerequisites

- Flutter SDK (`3.x` / Dart `3.x`)
- Android Studio / Xcode (for running on emulators or physical devices)

### Run Locally

```bash
flutter pub get
flutter run
```

### Run Verification & Tests

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

The test suite currently includes **40 unit and widget tests** covering validators, GetX controllers, user flows, and compact-screen layout safety.

### Build Release APK

```bash
flutter build apk --release --target-platform android-arm64
```
