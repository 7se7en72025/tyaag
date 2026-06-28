import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class FastingTrackerScreen extends StatefulWidget {
  const FastingTrackerScreen({super.key});

  @override
  State<FastingTrackerScreen> createState() => _FastingTrackerScreenState();
}

class _FastingTrackerScreenState extends State<FastingTrackerScreen> {
  final List<_FastingEntry> _fasts = [
    _FastingEntry('Ramzan Roza', 'Ongoing', 12, null, AppColors.blockPrayer, true),
    _FastingEntry('Ekadashi', 'Upcoming', 0, DateTime.now().add(const Duration(days: 3)), AppColors.warning, false),
    _FastingEntry('Karva Chauth', 'Upcoming', 0, DateTime.now().add(const Duration(days: 45)), AppColors.accent, false),
    _FastingEntry('Navratri Vrat', 'Upcoming', 0, DateTime.now().add(const Duration(days: 120)), AppColors.success, false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Fasting Tracker')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _summaryCard(),
          const SizedBox(height: 20),
          Text('Fasts', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          ..._fasts.map((f) => _fastCard(f)),
          const SizedBox(height: 20),
          Text('Upcoming Fasts', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          _upcomingFastsCalendar(),
        ],
      ),
    );
  }

  Widget _summaryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.blockPrayer, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text('Total Fasts Completed', style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 4),
          const Text('47', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          const Text('this year', style: TextStyle(color: Colors.white60, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _fastCard(_FastingEntry fast) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: fast.isActive ? fast.color.withOpacity(0.08) : AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: fast.isActive ? fast.color.withOpacity(0.3) : AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: fast.isActive ? fast.color : AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              fast.isActive ? Icons.check : Icons.access_time,
              color: fast.isActive ? Colors.white : AppColors.textTertiary,
              size: 20,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(fast.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                Text(
                  fast.isActive
                      ? 'Day ${fast.currentDay} of fasting'
                      : fast.dueDate != null
                          ? 'in ${fast.dueDate!.difference(DateTime.now()).inDays} days'
                          : fast.status,
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          if (fast.isActive)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: fast.color, borderRadius: BorderRadius.circular(8)),
              child: const Text('Ongoing', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
            )
          else if (fast.dueDate != null)
            Text(
              '${fast.dueDate!.day}/${fast.dueDate!.month}',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: fast.color),
            ),
        ],
      ),
    );
  }

  Widget _upcomingFastsCalendar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(icon: const Icon(Icons.chevron_left), onPressed: () {}),
              Text('Ramadan 2026', style: Theme.of(context).textTheme.titleSmall),
              IconButton(icon: const Icon(Icons.chevron_right), onPressed: () {}),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: List.generate(30, (i) {
              final isFasted = i < 12;
              return Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: isFasted
                      ? AppColors.blockPrayer
                      : i == 12
                          ? AppColors.warning
                          : AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(
                  child: Text(
                    '${i + 1}',
                    style: TextStyle(
                      fontSize: 11,
                      color: isFasted || i == 12 ? Colors.white : AppColors.textTertiary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _FastingEntry {
  final String name;
  final String status;
  final int currentDay;
  final DateTime? dueDate;
  final Color color;
  final bool isActive;
  _FastingEntry(this.name, this.status, this.currentDay, this.dueDate, this.color, this.isActive);
}
