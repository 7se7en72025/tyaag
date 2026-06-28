import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class ModuleMarketplaceScreen extends StatefulWidget {
  const ModuleMarketplaceScreen({super.key});

  @override
  State<ModuleMarketplaceScreen> createState() => _ModuleMarketplaceScreenState();
}

class _ModuleMarketplaceScreenState extends State<ModuleMarketplaceScreen> {
  String _selectedCategory = 'All';
  final _modules = <_Module>[
    _Module('habits', 'Habits & Streaks', 'Track daily habits with streaks', Icons.check_circle, 'Home', true),
    _Module('timeline', 'Time Tracker', 'Log how you spend each hour', Icons.schedule, 'Home', true),
    _Module('spiritual', 'Spiritual Practice', 'Prayer times & reminders', Icons.self_improvement, 'Home', true),
    _Module('inventory', 'Household Inventory', 'Track pantry & supplies', Icons.kitchen, 'Home', true),
    _Module('finance', 'Finance', 'Track income & expenses', Icons.account_balance_wallet, 'Money', true),
    _Module('bills', 'Bills & Dues', 'Never miss a payment', Icons.receipt_long, 'Money', true),
    _Module('udhaar', 'Udhaar Ledger', 'Track money lent & borrowed', Icons.handshake, 'Money', false),
    _Module('health', 'Health & Body', 'Water, sleep, workouts', Icons.favorite, 'Health', false),
    _Module('medicine', 'Medicine Stock', 'Track tablet counts & refills', Icons.medication, 'Health', false),
    _Module('vehicle', 'Vehicle', 'Fuel, service, compliance', Icons.directions_car, 'Travel', false),
    _Module('pets', 'Pet Care', 'Feeding & vet reminders', Icons.pets, 'Family', false),
    _Module('plants', 'Plant Care', 'Watering & fertilizing', Icons.eco, 'Family', false),
    _Module('documents', 'Document Vault', 'Store & track expiry dates', Icons.folder, 'Home', false),
    _Module('relationships', 'People & CRM', 'Track contacts & birthdays', Icons.people, 'Family', false),
    _Module('work', 'Work Mode', 'Meetings, tasks, leave', Icons.work, 'Work', false),
    _Module('sleep', 'Sleep Tracker', 'Sleep quality & debt', Icons.bedtime, 'Health', false),
  ];

  List<_Module> get _filteredModules {
    if (_selectedCategory == 'All') return _modules;
    return _modules.where((m) => m.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['All', ..._modules.map((m) => m.category).toSet().toList()..sort()];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Module Marketplace')),
      body: Column(
        children: [
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = _selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedCategory = cat),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
                      ),
                      child: Center(
                        child: Text(
                          cat,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: isSelected ? Colors.white : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _filteredModules.length,
              itemBuilder: (context, index) {
                final module = _filteredModules[index];
                return _moduleTile(module);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _moduleTile(_Module module) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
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
              color: (module.enabled ? AppColors.primary : AppColors.surfaceVariant).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              module.icon,
              color: module.enabled ? AppColors.primary : AppColors.textTertiary,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(module.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                Text(module.description, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
          ),
          Switch(
            value: module.enabled,
            onChanged: (val) => setState(() => module.enabled = val),
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}

class _Module {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final String category;
  bool enabled;

  _Module(this.id, this.name, this.description, this.icon, this.category, this.enabled);
}
