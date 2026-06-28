class AppConstants {
  static const String appName = 'Niyam';
  static const String appTagline = 'Discipline, one day at a time';

  static const int maxActiveHabits = 12;
  static const int softWarningHabits = 6;

  static const Duration checkInTarget = Duration(seconds: 3);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // Timeline hours
  static const int dayStartHour = 0;
  static const int dayEndHour = 24;

  // Streak milestones
  static const List<int> streakMilestones = [3, 7, 14, 21, 30, 60, 90, 100, 180, 365];
}
