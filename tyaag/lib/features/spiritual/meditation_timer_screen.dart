import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class MeditationTimerScreen extends StatefulWidget {
  const MeditationTimerScreen({super.key});

  @override
  State<MeditationTimerScreen> createState() => _MeditationTimerScreenState();
}

class _MeditationTimerScreenState extends State<MeditationTimerScreen>
    with SingleTickerProviderStateMixin {
  int _selectedMinutes = 10;
  int _remainingSeconds = 0;
  bool _isRunning = false;
  bool _isFinished = false;
  Timer? _timer;
  late AnimationController _animController;

  final _presets = [5, 10, 15, 20, 30, 45, 60];
  String _bellSound = 'Tibetan Bowl';

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _remainingSeconds = _selectedMinutes * 60;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    final totalSeconds = _selectedMinutes * 60;
    final progress = totalSeconds > 0 ? 1 - (_remainingSeconds / totalSeconds) : 0.0;

    return Scaffold(
      backgroundColor: _isRunning ? const Color(0xFF1A1D2E) : AppColors.background,
      appBar: AppBar(
        backgroundColor: _isRunning ? const Color(0xFF1A1D2E) : AppColors.background,
        title: Text('Meditation',
            style: TextStyle(color: _isRunning ? Colors.white : AppColors.textPrimary)),
        iconTheme: IconThemeData(color: _isRunning ? Colors.white : AppColors.textPrimary),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!_isRunning && !_isFinished) ...[
                Text('Choose duration',
                    style: TextStyle(fontSize: 18, color: AppColors.textSecondary)),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: _presets.map((m) {
                    final isSelected = _selectedMinutes == m;
                    return GestureDetector(
                      onTap: () => setState(() {
                        _selectedMinutes = m;
                        _remainingSeconds = m * 60;
                      }),
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.blockPrayer : AppColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected ? AppColors.blockPrayer : AppColors.border,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '${m}m',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: isSelected ? Colors.white : AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _startTimer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blockPrayer,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text('Begin', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  ),
                ),
              ] else ...[
                SizedBox(
                  width: 240,
                  height: 240,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 240,
                        height: 240,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 8,
                          backgroundColor: Colors.white12,
                          valueColor: AlwaysStoppedAnimation(
                            _isFinished ? AppColors.success : AppColors.blockPrayer,
                          ),
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_isFinished) ...[
                            const Icon(Icons.check_circle, color: AppColors.success, size: 48),
                            const SizedBox(height: 8),
                            const Text('Complete',
                                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
                          ] else ...[
                            Text('$minutes:$seconds',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 48,
                                    fontWeight: FontWeight.w800)),
                            const SizedBox(height: 4),
                            Text(_selectedMantra,
                                style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14)),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                if (_isFinished) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _finishAction(Icons.refresh, 'Again', () {
                        setState(() {
                          _isFinished = false;
                          _remainingSeconds = _selectedMinutes * 60;
                        });
                      }),
                      const SizedBox(width: 24),
                      _finishAction(Icons.check, 'Done', () {
                        setState(() {
                          _isFinished = false;
                          _isRunning = false;
                          _remainingSeconds = _selectedMinutes * 60;
                        });
                      }),
                    ],
                  ),
                ] else
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: _pauseResume,
                        child: Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.15),
                          ),
                          child: Icon(
                            _isRunning ? Icons.pause : Icons.play_arrow,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ),
                      const SizedBox(width: 24),
                      GestureDetector(
                        onTap: _stopTimer,
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.1),
                          ),
                          child: const Icon(Icons.stop, color: Colors.white54, size: 24),
                        ),
                      ),
                    ],
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String get _selectedMantra {
    switch (_bellSound) {
      case 'Tibetan Bowl': return '🧘 Breathe in... breathe out...';
      case 'Bell': return '🔔 Focus on the present moment';
      default: return '🧘 Breathe in... breathe out...';
    }
  }

  void _startTimer() {
    setState(() {
      _isRunning = true;
      _remainingSeconds = _selectedMinutes * 60;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      } else {
        timer.cancel();
        HapticFeedback.heavyImpact();
        setState(() {
          _isRunning = false;
          _isFinished = true;
        });
      }
    });
  }

  void _pauseResume() {
    setState(() => _isRunning = !_isRunning);
    if (_isRunning) {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_remainingSeconds > 0 && _isRunning) {
          setState(() => _remainingSeconds--);
        } else if (_remainingSeconds <= 0) {
          timer.cancel();
          HapticFeedback.heavyImpact();
          setState(() {
            _isRunning = false;
            _isFinished = true;
          });
        }
      });
    } else {
      _timer?.cancel();
    }
  }

  void _stopTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _isFinished = false;
      _remainingSeconds = _selectedMinutes * 60;
    });
  }

  Widget _finishAction(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.15),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13)),
        ],
      ),
    );
  }
}
