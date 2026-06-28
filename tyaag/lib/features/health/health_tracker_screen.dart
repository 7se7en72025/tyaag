import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class HealthTrackerScreen extends StatefulWidget {
  const HealthTrackerScreen({super.key});

  @override
  State<HealthTrackerScreen> createState() => _HealthTrackerScreenState();
}

class _HealthTrackerScreenState extends State<HealthTrackerScreen> {
  int _waterIntake = 0;
  final int _waterTarget = 8;
  double _sleepHours = 0;
  int _steps = 0;
  double _weight = 72.5;
  String _selectedTab = 'today';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Health')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildTabs(),
          const SizedBox(height: 20),
          if (_selectedTab == 'today') ...[
            _waterCard(),
            const SizedBox(height: 12),
            _sleepCard(),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _stepsCard()),
                const SizedBox(width: 12),
                Expanded(child: _weightCard()),
              ],
            ),
            const SizedBox(height: 12),
            _workoutCard(),
          ] else if (_selectedTab == 'water') ...[
            _waterDetail(),
          ] else if (_selectedTab == 'sleep') ...[
            _sleepDetail(),
          ] else ...[
            _weightDetail(),
          ],
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Row(
      children: ['today', 'water', 'sleep', 'weight'].map((tab) {
        final isSelected = _selectedTab == tab;
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () => setState(() => _selectedTab = tab),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
              ),
              child: Text(tab[0].toUpperCase() + tab.substring(1),
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500,
                      color: isSelected ? Colors.white : AppColors.textSecondary)),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _waterCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.info.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Water Intake', style: Theme.of(context).textTheme.titleSmall),
              Text('$_waterIntake/$_waterTarget glasses',
                  style: TextStyle(color: AppColors.info, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: _waterIntake / _waterTarget,
              backgroundColor: AppColors.surfaceVariant,
              color: AppColors.info,
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _waterButton(Icons.remove, () {
                if (_waterIntake > 0) setState(() => _waterIntake--);
              }),
              ...List.generate(_waterTarget, (i) => Container(
                width: 28, height: 28,
                decoration: BoxDecoration(
                  color: i < _waterIntake ? AppColors.info : AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(Icons.water_drop, size: 16,
                    color: i < _waterIntake ? Colors.white : AppColors.textTertiary),
              )),
              _waterButton(Icons.add, () {
                if (_waterIntake < _waterTarget + 4) setState(() => _waterIntake++);
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _waterButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32, height: 32,
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 18, color: AppColors.textSecondary),
      ),
    );
  }

  Widget _sleepCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sleep', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.bedtime, color: AppColors.blockPrayer, size: 24),
              const SizedBox(width: 12),
              Text('${_sleepHours.toStringAsFixed(1)} hours',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.blockPrayer)),
              const Spacer(),
              TextButton(
                onPressed: () async {
                  final time = await showTimePicker(context: context, initialTime: const TimeOfDay(hour: 23, minute: 0));
                  if (time != null) setState(() => _sleepHours = 7.5);
                },
                child: const Text('Log sleep'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stepsCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.directions_walk, color: AppColors.success, size: 20),
          const SizedBox(height: 8),
          Text('$_steps', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.success)),
          const SizedBox(height: 2),
          Text('Steps', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        ],
      ),
    );
  }

  Widget _weightCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.monitor_weight, color: AppColors.warning, size: 20),
          const SizedBox(height: 8),
          Text('${_weight}kg', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.warning)),
          const SizedBox(height: 2),
          Text('Weight', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        ],
      ),
    );
  }

  Widget _workoutCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Workout Streak', style: Theme.of(context).textTheme.titleSmall),
              Text('14 days 🔥', style: TextStyle(color: AppColors.streakFire, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _workoutStat('Mon', true),
              _workoutStat('Tue', true),
              _workoutStat('Wed', true),
              _workoutStat('Thu', false),
              _workoutStat('Fri', true),
              _workoutStat('Sat', true),
              _workoutStat('Sun', false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _workoutStat(String day, bool done) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 32, height: 32,
            decoration: BoxDecoration(
              color: done ? AppColors.success : AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(done ? Icons.check : Icons.close, size: 16,
                color: done ? Colors.white : AppColors.textTertiary),
          ),
          const SizedBox(height: 4),
          Text(day, style: TextStyle(fontSize: 10, color: AppColors.textTertiary)),
        ],
      ),
    );
  }

  Widget _waterDetail() {
    return Column(
      children: [
        _weeklyChart('Water (glasses)', [6, 7, 5, 8, 7, 6, 4], 8, AppColors.info),
        const SizedBox(height: 16),
        _statRow('Daily average', '6.3 glasses'),
        _statRow('Best day', 'Wednesday (8 glasses)'),
        _statRow('Streak', '5 days'),
      ],
    );
  }

  Widget _sleepDetail() {
    return Column(
      children: [
        _weeklyChart('Sleep (hours)', [7.5, 6.8, 8.0, 7.2, 5.5, 7.0, 6.5], 8, AppColors.blockPrayer),
        const SizedBox(height: 16),
        _statRow('Average', '6.9 hours'),
        _statRow('Sleep debt', '1.2 hours'),
        _statRow('Best night', 'Wednesday (8.0h)'),
      ],
    );
  }

  Widget _weightDetail() {
    return Column(
      children: [
        Container(
          height: 200,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: const Center(child: Text('Weight trend chart', style: TextStyle(color: AppColors.textSecondary))),
        ),
        const SizedBox(height: 16),
        _statRow('Current', '72.5 kg'),
        _statRow('30 days ago', '73.2 kg'),
        _statRow('Change', '-0.7 kg', color: AppColors.success),
      ],
    );
  }

  Widget _weeklyChart(String label, List<double> values, double max, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(values.length, (i) {
                final barHeight = (values[i] / max * 100);
                final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(values[i].toStringAsFixed(1),
                          style: TextStyle(fontSize: 9, color: AppColors.textTertiary)),
                      const SizedBox(height: 4),
                      Container(
                        height: barHeight,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(days[i], style: TextStyle(fontSize: 10, color: AppColors.textTertiary)),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statRow(String label, String value, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
          Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: color ?? AppColors.textPrimary)),
        ],
      ),
    );
  }
}
