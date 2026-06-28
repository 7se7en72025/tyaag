import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _quietHoursEnabled = true;
  TimeOfDay _quietStart = const TimeOfDay(hour: 22, minute: 0);
  TimeOfDay _quietEnd = const TimeOfDay(hour: 7, minute: 0);
  bool _simpleMode = false;
  bool _anonymousMode = false;
  bool _gentleTone = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _sectionTitle('Notifications'),
          _switchTile('Quiet Hours', 'Suppress notifications during set hours', _quietHoursEnabled, (v) {
            setState(() => _quietHoursEnabled = v);
          }),
          if (_quietHoursEnabled) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Quiet start'),
              subtitle: Text(_quietStart.format(context)),
              onTap: () async {
                final t = await showTimePicker(context: context, initialTime: _quietStart);
                if (t != null) setState(() => _quietStart = t);
              },
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Quiet end'),
              subtitle: Text(_quietEnd.format(context)),
              onTap: () async {
                final t = await showTimePicker(context: context, initialTime: _quietEnd);
                if (t != null) setState(() => _quietEnd = t);
              },
            ),
          ],
          _switchTile('Gentle tone', 'Supportive copy instead of guilt-driven', _gentleTone, (v) {
            setState(() => _gentleTone = v);
          }),
          const SizedBox(height: 20),
          _sectionTitle('Accessibility'),
          _switchTile('Simple Mode', 'Large text, icon-first, TTS', _simpleMode, (v) {
            setState(() => _simpleMode = v);
          }),
          const SizedBox(height: 20),
          _sectionTitle('Privacy'),
          _switchTile('Anonymous Mode', 'No name or identifying info', _anonymousMode, (v) {
            setState(() => _anonymousMode = v);
          }),
          _settingsTile(Icons.phone_android, 'Keep data on device', 'All data stored locally', () {}),
          _settingsTile(Icons.download, 'Export Data', 'PDF or CSV', () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Export feature coming soon'),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            );
          }),
          const SizedBox(height: 20),
          _sectionTitle('Danger Zone'),
          _settingsTile(Icons.delete_forever, 'Delete all data', '', () {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text('Delete all data?'),
                content: const Text('This action cannot be undone. All your habits, entries, and settings will be permanently removed.'),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Delete', style: TextStyle(color: AppColors.error)),
                  ),
                ],
              ),
            );
          }, color: AppColors.error),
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

  Widget _switchTile(String title, String subtitle, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      value: value,
      onChanged: onChanged,
      activeColor: AppColors.primary,
    );
  }

  Widget _settingsTile(IconData icon, String title, String subtitle, VoidCallback onTap, {Color? color}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: (color ?? AppColors.textSecondary).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color ?? AppColors.textSecondary, size: 20),
      ),
      title: Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: color)),
      subtitle: subtitle.isNotEmpty ? Text(subtitle, style: TextStyle(fontSize: 12, color: AppColors.textTertiary)) : null,
      trailing: Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textTertiary),
      onTap: onTap,
    );
  }
}
