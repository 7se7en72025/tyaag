import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class JapaCounterScreen extends StatefulWidget {
  const JapaCounterScreen({super.key});

  @override
  State<JapaCounterScreen> createState() => _JapaCounterScreenState();
}

class _JapaCounterScreenState extends State<JapaCounterScreen> {
  int _count = 0;
  int _target = 108;
  int _malaRounds = 0;
  String _selectedMantra = 'Om Namah Shivaya';

  final _mantras = [
    ('Om Namah Shivaya', '🕉️'),
    ('Hare Krishna', '🙏'),
    ('Om Mani Padme Hum', '☸️'),
    ('Allah Hu', '☪️'),
    ('Waheguru', '🙏'),
    ('Jesus Prayer', '✝️'),
    ('Custom', '✨'),
  ];

  @override
  Widget build(BuildContext context) {
    final progress = _count / _target;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Japa Counter'),
        actions: [
          IconButton(icon: const Icon(Icons.settings), onPressed: _showSettings),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.blockPrayer.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(_mantras.firstWhere((m) => m.$1 == _selectedMantra).$2,
                        style: const TextStyle(fontSize: 18)),
                    const SizedBox(width: 8),
                    Text(_selectedMantra,
                        style: TextStyle(color: AppColors.blockPrayer, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: 220,
                height: 220,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 220,
                      height: 220,
                      child: CircularProgressIndicator(
                        value: progress.clamp(0.0, 1.0),
                        strokeWidth: 12,
                        backgroundColor: AppColors.surfaceVariant,
                        valueColor: AlwaysStoppedAnimation(AppColors.blockPrayer),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$_count',
                          style: TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.w800,
                            color: AppColors.blockPrayer,
                          ),
                        ),
                        Text(
                          'of $_target',
                          style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '$_malaRounds malas completed',
                style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 40),
              GestureDetector(
                onTap: _increment,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.blockPrayer,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.blockPrayer.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 40),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Tap to count',
                style: TextStyle(fontSize: 13, color: AppColors.textTertiary),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _actionButton(Icons.undo, 'Undo', _undo),
                  const SizedBox(width: 24),
                  _actionButton(Icons.refresh, 'Reset', _reset),
                  const SizedBox(width: 24),
                  _actionButton(Icons.vibration, 'Vibrate', () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _increment() {
    HapticFeedback.lightImpact();
    setState(() {
      _count++;
      if (_count >= _target) {
        _malaRounds++;
        _count = 0;
        HapticFeedback.heavyImpact();
      }
    });
  }

  void _undo() {
    if (_count > 0) {
      setState(() => _count--);
    }
  }

  void _reset() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Reset counter?'),
        content: Text('Current count: $_count'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              setState(() => _count = 0);
              Navigator.pop(context);
            },
            child: const Text('Reset', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.textSecondary, size: 20),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 11, color: AppColors.textTertiary)),
        ],
      ),
    );
  }

  void _showSettings() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Mantra', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            ..._mantras.map((m) => ListTile(
              leading: Text(m.$2, style: const TextStyle(fontSize: 24)),
              title: Text(m.$1),
              trailing: _selectedMantra == m.$1
                  ? const Icon(Icons.check, color: AppColors.blockPrayer)
                  : null,
              onTap: () {
                setState(() => _selectedMantra = m.$1);
                Navigator.pop(context);
              },
            )),
            const SizedBox(height: 12),
            const Text('Target per round', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Row(
              children: [27, 54, 108, 1000].map((t) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text('$t'),
                    selected: _target == t,
                    onSelected: (_) => setState(() => _target = t),
                    selectedColor: AppColors.blockPrayer,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
