import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tyaag/core/theme/app_theme.dart';
import 'package:tyaag/shared/widgets/habit_checklist.dart';
import 'package:tyaag/shared/widgets/streak_heatmap.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  int _selectedTab = 0;
  bool _timerRunning = false;
  int _timerSeconds = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Practice', style: Theme.of(context).textTheme.headlineSmall),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: () {},
                    color: AppColors.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _buildSegmentedControl(),
            Expanded(
              child: IndexedStack(
                index: _selectedTab,
                children: [_buildSpiritualTab(), _buildHabitsTab(), _buildFocusTab()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSegmentedControl() {
    final tabs = ['Spiritual', 'Habits', 'Focus'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 42,
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: List.generate(tabs.length, (index) {
            final isSelected = _selectedTab == index;
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _selectedTab = index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.surface : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: isSelected
                        ? [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 4, offset: const Offset(0, 1))]
                        : null,
                  ),
                  child: Center(
                    child: Text(
                      tabs[index],
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                        color: isSelected ? AppColors.primary : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildSpiritualTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _quickNavCard('Prayer Times', 'Fajr, Zuhr, Asr, Maghrib, Isha + Qibla', Icons.access_time, AppColors.blockPrayer, () => context.push('/prayer-times')),
        const SizedBox(height: 8),
        _quickNavCard('Fasting Tracker', 'Ramzan, Ekadashi, Navratri, Karva Chauth', Icons.nightlight_round, AppColors.blockPrayer, () => context.push('/fasting')),
        const SizedBox(height: 8),
        _quickNavCard('Japa Counter', '108-bead mala with mantra selection', Icons.circle_outlined, AppColors.blockPrayer, () => context.push('/japa')),
        const SizedBox(height: 8),
        _quickNavCard('Meditation Timer', 'Guided sessions with Tibetan bowl', Icons.self_improvement, AppColors.blockPrayer, () => context.push('/meditation')),
        const SizedBox(height: 8),
        _quickNavCard('Starter Programs', '7-day Fajr, 30-day detox, and more', Icons.play_circle_outline, AppColors.primary, () => context.push('/starter-programs')),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              Text('🔥 12-day streak', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.streakFire)),
              const SizedBox(height: 4),
              Text('Keep going!', style: TextStyle(color: AppColors.textSecondary)),
              const SizedBox(height: 16),
              StreakHeatmap(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _quickNavCard(String title, String subtitle, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  Text(subtitle, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.textTertiary, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHabitsTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Sadhna', style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.textSecondary)),
        const SizedBox(height: 8),
        HabitChecklist(
          habits: const [
            ('Morning prayer', '\u{1F54C}', false),
            ('Read scripture', '\u{1F4D6}', false),
            ('Japa 108 rounds', '\u{1F9D8}', false),
            ('Gratitude journal', '\u{1F4DD}', false),
          ],
          onToggle: (i) {},
        ),
        const SizedBox(height: 24),
        Text('Niyam', style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.textSecondary)),
        const SizedBox(height: 8),
        HabitChecklist(
          habits: const [
            ('Wake up before 6 AM', '\u23F0', true),
            ('No phone first hour', '\u{1F4F5}', false),
            ('Cold shower', '\u{1F9CA}', false),
            ('Drink 3L water', '\u{1F4A7}', false),
          ],
          onToggle: (i) {},
        ),
        const SizedBox(height: 24),
        Text('Kaam', style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.textSecondary)),
        const SizedBox(height: 8),
        HabitChecklist(
          habits: const [
            ('Finish project report', '\u{1F4C4}', false),
            ('Call electrician', '\u{1F4DE}', false),
            ('Buy groceries', '\u{1F6D2}', true),
          ],
          onToggle: (i) {},
        ),
        const SizedBox(height: 20),
        _quickNavCard('Share Milestone', 'Generate a shareable streak card', Icons.share, AppColors.primary, () => context.push('/share-card')),
      ],
    );
  }

  Widget _buildFocusTab() {
    final minutes = (_timerSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_timerSeconds % 60).toString().padLeft(2, '0');

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Pomodoro Timer', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('25 minutes of focused work', style: TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 40),
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surface,
                border: Border.all(color: _timerRunning ? AppColors.primary : AppColors.border, width: 4),
              ),
              child: Center(
                child: Text(
                  '$minutes:$seconds',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w800,
                    color: _timerRunning ? AppColors.primary : AppColors.textPrimary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _timerButton(
                  _timerRunning ? Icons.pause : Icons.play_arrow,
                  _timerRunning ? 'Pause' : 'Start',
                  () {
                    setState(() {
                      _timerRunning = !_timerRunning;
                      if (_timerRunning) _startTimer();
                    });
                  },
                ),
                const SizedBox(width: 16),
                _timerButton(Icons.stop, 'Reset', () {
                  setState(() {
                    _timerRunning = false;
                    _timerSeconds = 0;
                  });
                }),
              ],
            ),
            const SizedBox(height: 40),
            _focusStats(),
          ],
        ),
      ),
    );
  }

  void _startTimer() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (_timerRunning && _timerSeconds < 1500) {
        setState(() => _timerSeconds++);
        return true;
      }
      return false;
    });
  }

  Widget _timerButton(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 6),
          Text(label, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        ],
      ),
    );
  }

  Widget _focusStats() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _focusStat('Today', '1.5h', '2 sessions'),
        _focusStat('This week', '8.2h', '14 sessions'),
        _focusStat('Avg/session', '25min', 'Best: 45min'),
      ],
    );
  }

  Widget _focusStat(String period, String value, String subtitle) {
    return Column(
      children: [
        Text(period, style: TextStyle(fontSize: 12, color: AppColors.textTertiary)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.primary)),
        const SizedBox(height: 2),
        Text(subtitle, style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
      ],
    );
  }
}
