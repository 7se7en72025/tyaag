# Tyaag

A Flutter cross-platform (iOS + Android) daily discipline, prayer, and life-admin tracker.

## Vision

Tyaag is a privacy-first, modular app that helps build daily discipline across spiritual practice, habits, finances, health, and life administration — without guilt or preachy copy. Every module is toggleable. No account required. Works entirely offline.

## Core Principles

- **Privacy-first** — anonymous mode, no cloud sync, local-only storage
- **Faith-agnostic core** — spiritual modules support multiple traditions (Islam, Hinduism, Christianity, Buddhism, Sikhism, Judaism, Secular)
- **Modular** — every feature is a toggle in the Module Marketplace; install only what you use
- **Under 3 seconds** — every check-in is designed to take less than 3 seconds
- **Gentle copy** — never guilt-driven, always encouraging

## Modules

| Category | Modules |
|----------|---------|
| **Spiritual** | Prayer Times, Fasting Tracker, Japa/Counter, Meditation Timer, Quran/Bible Reading |
| **Habits** | Daily Habits (Sadhna/Niyam/Kaam), Streaks & Heatmaps, Starter Programs |
| **Life Admin** | Household Inventory, Bills & Dues, Udhaar Ledger, Documents Vault |
| **Finance** | Income & Expense Tracker, Category Breakdown |
| **Health** | Water, Sleep, Steps, Weight, Workout Streak |
| **Wellness** | Mood & Journal, Reading Tracker |
| **Social** | People & Contacts, Volunteer/Blood Donation |
| **Pet** | Virtual Pet (Finch-style optional gentle mode) |
| **Milestones** | Shareable Streak Cards, Lifetime Stats |

## Tech Stack

- **Framework:** Flutter (Dart)
- **Database:** Drift (SQLite) — local-first, no cloud
- **Routing:** GoRouter with shell navigation
- **Prayer Times:** Adhan library (location-based)
- **Charts:** fl_chart
- **Sharing:** share_plus

## Getting Started

```bash
flutter pub get
flutter run
```

## Status

Early development. Full spec covers 20 feature areas across spiritual practice, household management, health tracking, finance, and social features.
