import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class StarterProgramsScreen extends StatelessWidget {
  const StarterProgramsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final programs = [
      _Program('First 7 Days of Fajr', 'Build your morning prayer habit with gentle daily goals', '🕌', AppColors.blockPrayer, '7 days', 'Beginner'),
      _Program('30-Day Digital Detox', 'Reduce screen time and reclaim your focus', '📵', AppColors.error, '30 days', 'Intermediate'),
      _Program('Morning Routine Builder', 'Wake up, pray, exercise, read — structured first 2 hours', '🌅', AppColors.warning, '14 days', 'Beginner'),
      _Program('Ramadan Preparation', 'Prepare body and mind for the blessed month', '☪️', AppColors.blockPrayer, '10 days', 'All levels'),
      _Program('Study Streak Starter', 'Consistent daily study for exam aspirants', '📚', AppColors.blockStudy, '21 days', 'Students'),
      _Program('108-Day Japa Challenge', 'Complete one full mala every day for 108 days', '🕉️', AppColors.blockPrayer, '108 days', 'Devotees'),
      _Program('Fitness Foundation', 'Build exercise habit from zero — walk, stretch, strengthen', '💪', AppColors.success, '30 days', 'Beginner'),
      _Program('Gratitude & Journal', 'Daily one-line gratitude + reflection practice', '📝', AppColors.accent, '21 days', 'All levels'),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Starter Programs')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: programs.length,
        itemBuilder: (context, index) => _programCard(context, programs[index]),
      ),
    );
  }

  Widget _programCard(BuildContext context, _Program program) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: program.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(child: Text(program.emoji, style: const TextStyle(fontSize: 24))),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(program.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        _tag(program.duration, AppColors.primary),
                        const SizedBox(width: 6),
                        _tag(program.level, AppColors.textSecondary),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(program.description, style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Starting "${program.title}"'),
                    backgroundColor: AppColors.success,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: program.color,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text('Start Program', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(text, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: color)),
    );
  }
}

class _Program {
  final String title, description, emoji, duration, level;
  final Color color;
  _Program(this.title, this.description, this.emoji, this.color, this.duration, this.level);
}
