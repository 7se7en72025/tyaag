import 'dart:math';
import 'package:flutter/material.dart';
import 'package:adhan/adhan.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class PrayerTimesScreen extends StatefulWidget {
  const PrayerTimesScreen({super.key});

  @override
  State<PrayerTimesScreen> createState() => _PrayerTimesScreenState();
}

class _PrayerTimesScreenState extends State<PrayerTimesScreen> {
  PrayerTimes? _prayerTimes;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadPrayerTimes();
  }

  Future<void> _loadPrayerTimes() async {
    try {
      final params = CalculationMethod.muslim_world_league.getParameters();
      params.madhab = Madhab.hanafi;
      final prayerTimes = PrayerTimes.today(
        Coordinates(28.6139, 77.2090),
        params,
      );
      setState(() {
        _prayerTimes = prayerTimes;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Prayer Times')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _prayerTimes == null
              ? const Center(child: Text('Could not load prayer times'))
              : ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    _qiblaCard(),
                    const SizedBox(height: 20),
                    Text('Today\'s Prayers', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 12),
                    _prayerTile('Fajr', _prayerTimes!.fajr, Icons.nightlight_round, AppColors.blockPrayer),
                    _prayerTile('Sunrise', _prayerTimes!.sunrise, Icons.wb_sunny_outlined, AppColors.warning),
                    _prayerTile('Zuhr', _prayerTimes!.dhuhr, Icons.wb_sunny, AppColors.warning),
                    _prayerTile('Asr', _prayerTimes!.asr, Icons.wb_cloudy, AppColors.blockWork),
                    _prayerTile('Maghrib', _prayerTimes!.maghrib, Icons.wb_twilight, AppColors.accent),
                    _prayerTile('Isha', _prayerTimes!.isha, Icons.nights_stay, AppColors.blockPrayer),
                  ],
                ),
    );
  }

  Widget _qiblaCard() {
    final qiblaAngle = _calculateQiblaAngle(28.6139, 77.2090);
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
      child: Row(
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: CustomPaint(
              painter: _QiblaCompassPainter(qiblaAngle),
              child: const Center(
                child: Icon(Icons.navigation, color: Colors.white, size: 32),
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Qibla Direction', style: TextStyle(color: Colors.white70, fontSize: 14)),
                const SizedBox(height: 4),
                Text(
                  '${qiblaAngle.toStringAsFixed(1)}°',
                  style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text('from North', style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  double _calculateQiblaAngle(double lat, double lng) {
    const kaabaLat = 21.4225 * pi / 180;
    const kaabaLng = 39.8262 * pi / 180;
    final userLat = lat * pi / 180;
    final userLng = lng * pi / 180;
    final dLng = kaabaLng - userLng;
    final y = sin(dLng);
    final x = cos(userLat) * tan(kaabaLat) - sin(userLat) * cos(dLng);
    return (atan2(y, x) * 180 / pi + 360) % 360;
  }

  Widget _prayerTile(String name, DateTime time, IconData icon, Color color) {
    final now = DateTime.now();
    final isPast = time.isBefore(now);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isPast ? AppColors.surfaceVariant : AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isPast ? AppColors.border : color.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isPast ? AppColors.surfaceVariant : color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: isPast ? AppColors.textTertiary : color, size: 20),
          ),
          const SizedBox(width: 12),
          Text(name, style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: isPast ? AppColors.textTertiary : AppColors.textPrimary,
          )),
          const Spacer(),
          Text(
            '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: isPast ? AppColors.textTertiary : color,
            ),
          ),
        ],
      ),
    );
  }
}

class _QiblaCompassPainter extends CustomPainter {
  final double direction;
  _QiblaCompassPainter(this.direction);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    final bgPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, radius, bgPaint);

    final dirRad = (direction - 90) * 3.14159 / 180;
    final arrowPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final end = Offset(
      center.dx + radius * 0.8 * cos(dirRad),
      center.dy + radius * 0.8 * sin(dirRad),
    );
    canvas.drawLine(center, end, arrowPaint);
  }

  @override
  bool shouldRepaint(covariant _QiblaCompassPainter old) => old.direction != direction;
}
