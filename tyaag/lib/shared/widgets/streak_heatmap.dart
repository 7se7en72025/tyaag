import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class StreakHeatmap extends StatelessWidget {
  const StreakHeatmap({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
          mainAxisSpacing: 3,
          crossAxisSpacing: 3,
        ),
        itemCount: 35,
        itemBuilder: (context, index) {
          final intensity = _getIntensity(index);
          return Container(
            decoration: BoxDecoration(
              color: _getColor(intensity),
              borderRadius: BorderRadius.circular(4),
            ),
          );
        },
      ),
    );
  }

  double _getIntensity(int index) {
    final rng = index % 7;
    if (rng == 0) return 0.0;
    if (rng == 3) return 1.0;
    if (rng == 5) return 0.7;
    if (index > 14 && index < 28) return 0.8;
    return 0.4;
  }

  Color _getColor(double intensity) {
    if (intensity == 0) return AppColors.surfaceVariant;
    if (intensity < 0.3) return AppColors.primary.withOpacity(0.15);
    if (intensity < 0.6) return AppColors.primary.withOpacity(0.35);
    if (intensity < 0.8) return AppColors.primary.withOpacity(0.6);
    return AppColors.primary;
  }
}
