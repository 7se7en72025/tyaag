import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class TimelineStrip extends StatelessWidget {
  final Function(int hour)? onBlockTap;
  const TimelineStrip({super.key, this.onBlockTap});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final currentHour = now.hour;

    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              itemCount: 24,
              itemBuilder: (context, index) {
                final block = _getBlockData(index);
                final isCurrent = index == currentHour;

                return GestureDetector(
                  onTap: () => onBlockTap?.call(index),
                  child: Container(
                    width: 36,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: block.color.withOpacity(isCurrent ? 1 : 0.3),
                      borderRadius: BorderRadius.circular(8),
                      border: isCurrent
                          ? Border.all(color: block.color, width: 2)
                          : null,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (block.label != null)
                          Text(
                            block.label!,
                            style: TextStyle(
                              fontSize: 14,
                              color: isCurrent ? Colors.white : block.color,
                            ),
                          ),
                        Text(
                          '${index.toString().padLeft(2, '0')}',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w400,
                            color: isCurrent ? Colors.white : AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  _BlockData _getBlockData(int hour) {
    if (hour >= 0 && hour < 6) return _BlockData(AppColors.blockSleep, null);
    if (hour == 6) return _BlockData(AppColors.blockPrayer, '🕌');
    if (hour >= 7 && hour < 9) return _BlockData(AppColors.blockExercise, '💪');
    if (hour >= 9 && hour < 17) return _BlockData(AppColors.blockWork, '💼');
    if (hour == 17) return _BlockData(AppColors.blockPrayer, '🕌');
    if (hour >= 18 && hour < 20) return _BlockData(AppColors.blockFamily, '👨‍👩‍👧');
    if (hour == 20) return _BlockData(AppColors.blockPrayer, '🕌');
    if (hour >= 21 && hour < 23) return _BlockData(AppColors.blockScroll, null);
    return _BlockData(AppColors.blockIdle, null);
  }
}

class _BlockData {
  final Color color;
  final String? label;
  _BlockData(this.color, this.label);
}
