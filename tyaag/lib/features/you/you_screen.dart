import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class YouScreen extends StatelessWidget {
  const YouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text('You', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 20),
            _profileHeader(context),
            const SizedBox(height: 24),
            _sectionTitle('Account'),
            _settingsTile(Icons.sync, 'Account & Sync', 'On-device only', () {}),
            _settingsTile(Icons.store, 'Module Marketplace', '6 modules enabled', () => context.push('/marketplace')),
            _settingsTile(Icons.tune, 'Notifications', 'Quiet hours: 10 PM - 7 AM', () => context.push('/settings')),
            const SizedBox(height: 20),
            _sectionTitle('Preferences'),
            _settingsTile(Icons.language, 'Language & Region', 'English', () {}),
            _settingsTile(Icons.accessibility_new, 'Accessibility', 'Simple mode off', () {}),
            _settingsTile(Icons.privacy_tip, 'Privacy & Data', 'All data on device', () {}),
            const SizedBox(height: 20),
            _sectionTitle('Insights'),
            _settingsTile(Icons.leaderboard, 'Lifetime Stats', 'Day 47 of using Niyam', () {}),
            _settingsTile(Icons.download, 'Export Data', 'PDF or CSV', () {}),
            const SizedBox(height: 20),
            _sectionTitle('Support'),
            _settingsTile(Icons.help_outline, 'Help & Feedback', '', () {}),
            _settingsTile(Icons.info_outline, 'About Tyaag', 'v1.0.0', () {}),
          ],
        ),
      ),
    );
  }

  Widget _profileHeader(BuildContext context) {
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
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Day 47',
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800),
                ),
                Text(
                  'of disciplined living',
                  style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textTertiary),
      ),
    );
  }

  Widget _settingsTile(IconData icon, String title, String subtitle, VoidCallback onTap) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.textSecondary, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      subtitle: subtitle.isNotEmpty
          ? Text(subtitle, style: TextStyle(fontSize: 12, color: AppColors.textTertiary))
          : null,
      trailing: Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textTertiary),
      onTap: onTap,
    );
  }
}
