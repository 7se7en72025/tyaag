import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class MoodJournalScreen extends StatefulWidget {
  const MoodJournalScreen({super.key});

  @override
  State<MoodJournalScreen> createState() => _MoodJournalScreenState();
}

class _MoodJournalScreenState extends State<MoodJournalScreen> {
  String? _todayMood;
  final _journalController = TextEditingController();
  final List<_JournalEntry> _entries = [
    _JournalEntry('Great', 'Productive day. Got everything done.', DateTime.now()),
    _JournalEntry('Good', 'Gym was good, felt tired after work.', DateTime.now().subtract(const Duration(days: 1))),
    _JournalEntry('Okay', 'Skipped Fajr, felt off all day.', DateTime.now().subtract(const Duration(days: 2))),
    _JournalEntry('Great', 'Ramzan day 5. Energy is up.', DateTime.now().subtract(const Duration(days: 3))),
  ];

  final _moods = [
    ('Great', '😊', AppColors.success),
    ('Good', '🙂', AppColors.primary),
    ('Okay', '😐', AppColors.warning),
    ('Low', '😔', AppColors.accent),
    ('Bad', '😞', AppColors.error),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Mood & Journal')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _todaySection(),
          const SizedBox(height: 24),
          Text('History', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          ..._entries.map((e) => _entryTile(e)),
        ],
      ),
    );
  }

  Widget _todaySection() {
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
          Text('How are you feeling?', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _moods.map((m) {
              final isSelected = _todayMood == m.$1;
              return GestureDetector(
                onTap: () => setState(() => _todayMood = m.$1),
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: isSelected ? m.$3.withOpacity(0.15) : AppColors.surfaceVariant,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? m.$3 : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Center(child: Text(m.$2, style: const TextStyle(fontSize: 24))),
                    ),
                    const SizedBox(height: 6),
                    Text(m.$1, style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected ? m.$3 : AppColors.textSecondary,
                    )),
                  ],
                ),
              );
            }).toList(),
          ),
          if (_todayMood != null) ...[
            const SizedBox(height: 16),
            TextField(
              controller: _journalController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Write a line about your day...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: AppColors.surfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                onPressed: () {
                  if (_journalController.text.isNotEmpty) {
                    setState(() {
                      _entries.insert(0, _JournalEntry(
                        _todayMood!, _journalController.text, DateTime.now()));
                      _journalController.clear();
                      _todayMood = null;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Journal entry saved'),
                        backgroundColor: AppColors.success,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Save', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _entryTile(_JournalEntry entry) {
    final moodData = _moods.firstWhere((m) => m.$1 == entry.mood);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: moodData.$3.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(child: Text(moodData.$2, style: const TextStyle(fontSize: 20))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.note, style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 4),
                Text(
                  '${entry.date.day}/${entry.date.month} · ${entry.mood}',
                  style: TextStyle(fontSize: 12, color: AppColors.textTertiary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _JournalEntry {
  final String mood;
  final String note;
  final DateTime date;
  _JournalEntry(this.mood, this.note, this.date);
}
