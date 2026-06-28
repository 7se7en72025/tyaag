import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tyaag/features/today/today_screen.dart';
import 'package:tyaag/features/practice/practice_screen.dart';
import 'package:tyaag/features/life/life_screen.dart';
import 'package:tyaag/features/you/you_screen.dart';
import 'package:tyaag/features/inventory/inventory_screen.dart';
import 'package:tyaag/features/finance/finance_screen.dart';
import 'package:tyaag/features/bills/bills_screen.dart';
import 'package:tyaag/features/onboarding/onboarding_screen.dart';
import 'package:tyaag/features/you/module_marketplace_screen.dart';
import 'package:tyaag/features/you/settings_screen.dart';
import 'package:tyaag/features/habits/habit_detail_screen.dart';
import 'package:tyaag/shared/widgets/shell_scaffold.dart';
import 'package:tyaag/features/spiritual/prayer_times_screen.dart';
import 'package:tyaag/features/spiritual/fasting_tracker_screen.dart';
import 'package:tyaag/features/spiritual/japa_counter_screen.dart';
import 'package:tyaag/features/spiritual/meditation_timer_screen.dart';
import 'package:tyaag/features/finance/udhaar_ledger_screen.dart';
import 'package:tyaag/features/health/health_tracker_screen.dart';
import 'package:tyaag/features/health/reading_tracker_screen.dart';
import 'package:tyaag/features/health/mood_journal_screen.dart';
import 'package:tyaag/features/practice/starter_programs_screen.dart';
import 'package:tyaag/features/practice/shareable_card_screen.dart';
import 'package:tyaag/features/you/document_vault_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => ShellScaffold(child: child),
      routes: [
        GoRoute(path: '/', builder: (_, __) => const TodayScreen()),
        GoRoute(path: '/practice', builder: (_, __) => const PracticeScreen()),
        GoRoute(path: '/life', builder: (_, __) => const LifeScreen()),
        GoRoute(path: '/you', builder: (_, __) => const YouScreen()),
      ],
    ),
    GoRoute(path: '/inventory', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const InventoryScreen()),
    GoRoute(path: '/finance', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const FinanceScreen()),
    GoRoute(path: '/bills', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const BillsScreen()),
    GoRoute(path: '/marketplace', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const ModuleMarketplaceScreen()),
    GoRoute(path: '/settings', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const SettingsScreen()),
    GoRoute(path: '/habit/:id', parentNavigatorKey: _rootNavigatorKey, builder: (_, state) => HabitDetailScreen(habitId: state.pathParameters['id']!)),
    GoRoute(path: '/prayer-times', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const PrayerTimesScreen()),
    GoRoute(path: '/fasting', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const FastingTrackerScreen()),
    GoRoute(path: '/japa', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const JapaCounterScreen()),
    GoRoute(path: '/meditation', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const MeditationTimerScreen()),
    GoRoute(path: '/udhaar', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const UdhaarLedgerScreen()),
    GoRoute(path: '/health', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const HealthTrackerScreen()),
    GoRoute(path: '/reading', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const ReadingTrackerScreen()),
    GoRoute(path: '/mood-journal', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const MoodJournalScreen()),
    GoRoute(path: '/starter-programs', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const StarterProgramsScreen()),
    GoRoute(path: '/share-card', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const ShareableCardScreen(streakDays: 100, habitName: 'Gym Workout')),
    GoRoute(path: '/documents', parentNavigatorKey: _rootNavigatorKey, builder: (_, __) => const DocumentVaultScreen()),
  ],
);
