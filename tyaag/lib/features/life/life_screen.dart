import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class LifeScreen extends StatelessWidget {
  const LifeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Life', style: Theme.of(context).textTheme.headlineSmall),
                    IconButton(
                      icon: const Icon(Icons.explore_outlined),
                      onPressed: () => context.push('/marketplace'),
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.0,
                ),
                delegate: SliverChildListDelegate([
                  _moduleCard(context, Icons.kitchen, 'Household', 'Milk: 2 days left', AppColors.warning, () => context.push('/inventory')),
                  _moduleCard(context, Icons.account_balance_wallet, 'Finance', '\u20B93,200 this week', AppColors.primary, () => context.push('/finance')),
                  _moduleCard(context, Icons.receipt_long, 'Bills', '2 due this month', AppColors.accent, () => context.push('/bills')),
                  _moduleCard(context, Icons.handshake, 'Udhaar', '\u20B9500 owed to you', AppColors.success, () => context.push('/udhaar')),
                  _moduleCard(context, Icons.favorite, 'Health', '3/8 glasses', AppColors.info, () => context.push('/health')),
                  _moduleCard(context, Icons.menu_book, 'Reading', '2 books open', AppColors.blockStudy, () => context.push('/reading')),
                  _moduleCard(context, Icons.mood, 'Mood', 'Logged today', AppColors.warning, () => context.push('/mood-journal')),
                  _moduleCard(context, Icons.folder, 'Documents', '3 expiring soon', AppColors.info, () => context.push('/documents')),
                  _moduleCard(context, Icons.people, 'People', '5 contacts', AppColors.success, () {}),
                  _moduleCard(context, Icons.directions_car, 'Vehicle', 'Service due', AppColors.warning, () {}),
                  _moduleCard(context, Icons.pets, 'Pets', 'Feeding due', AppColors.accent, () {}),
                  _moduleCard(context, Icons.eco, 'Plants', 'Water today', AppColors.success, () {}),
                ]),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: _exploreMoreCard(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _moduleCard(BuildContext context, IconData icon, String title, String stat, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(stat, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _exploreMoreCard(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/marketplace'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.primary.withOpacity(0.15)),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.add, color: AppColors.primary),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Explore more modules', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text('Customize your app', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
