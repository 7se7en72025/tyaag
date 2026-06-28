# tyaag

Tyaag — Daily Discipline & Life Tracker

A Flutter app for building habits, tracking time, managing spiritual practice, household inventory, finance, and more. Local-first, privacy-first, modular.

## Getting Started

```bash
cd tyaag
flutter pub get
flutter run
```

## Architecture

- **Flutter** (iOS + Android)
- **Drift/SQLite** for local-first storage
- **GoRouter** for navigation
- **Material 3** design system

## Structure

```
lib/
├── core/          # Theme, constants, database, router
├── features/      # Screen modules (today, practice, life, you, inventory, finance, bills, etc.)
├── shared/        # Reusable widgets (quick add, habit checklist, timeline, heatmap)
└── l10n/          # Localization
```
