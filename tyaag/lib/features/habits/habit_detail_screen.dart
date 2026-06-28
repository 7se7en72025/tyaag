import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';
import 'package:tyaag/shared/widgets/streak_heatmap.dart';

class HabitDetailScreen extends StatelessWidget {
  final String habitId;
  const HabitDetailScreen({super.key, required this.habitId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Habit Details'),
        actions: [
          IconButton(icon: const Icon(Icons.edit), onPressed: () {}),
          IconButton(icon: const Icon(Icons.archive), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _header(context),
          const SizedBox(height: 24),
          Text('Consistency', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          StreakHeatmap(),
          const SizedBox(height: 24),
          Text('Stats', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          _statsGrid(),
          const SizedBox(height: 24),
          Text('History', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          ..._historyList(),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text('💪', style: TextStyle(fontSize: 40)),
          const SizedBox(height: 8),
          const Text(
            'Gym Workout',
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _streakStat('Current', '14'),
              _streakStat('Best', '30'),
              _streakStat('Total', '89'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _streakStat(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
        Text(label, style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12)),
      ],
    );
  }

  Widget _statsGrid() {
    return Row(
      children: [
        _statCard('73%', 'This month', AppColors.success),
        const SizedBox(width: 12),
        _statCard('4.2', 'Avg per week', AppColors.primary),
        const SizedBox(width: 12),
        _statCard('14', 'Day streak', AppColors.streakFire),
      ],
    );
  }

  Widget _statCard(String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: color)),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }

  List<Widget> _historyList() {
    return List.generate(7, (index) {
      final date = DateTime.now().subtract(Duration(days: index));
      final done = index != 2 && index != 5;
      return Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: done ? AppColors.success : AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                done ? Icons.check : Icons.close,
                color: done ? Colors.white : AppColors.error,
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              _formatDate(date),
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            Text(
              done ? 'Completed' : 'Missed',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: done ? AppColors.success : AppColors.error,
              ),
            ),
          ],
        ),
      );
    });
  }

  String _formatDate(DateTime date) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${days[date.weekday - 1]}, ${months[date.month - 1]} ${date.day}';
  }
}
