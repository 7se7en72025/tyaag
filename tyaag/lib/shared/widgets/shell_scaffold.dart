import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tyaag/core/theme/app_theme.dart';
import 'package:tyaag/shared/widgets/quick_add_sheet.dart';

class ShellScaffold extends StatelessWidget {
  final Widget child;
  const ShellScaffold({super.key, required this.child});

  int _currentIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/practice')) return 1;
    if (location.startsWith('/life')) return 2;
    if (location.startsWith('/you')) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final index = _currentIndex(context);

    return Scaffold(
      body: child,
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showQuickAdd(context),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 4,
        child: const Icon(Icons.add, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        color: AppColors.surface,
        elevation: 8,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(context, Icons.wb_sunny_outlined, 'Today', 0, index),
              _navItem(context, Icons.self_improvement, 'Practice', 1, index),
              const SizedBox(width: 48),
              _navItem(context, Icons.grid_view_rounded, 'Life', 2, index),
              _navItem(context, Icons.person_outline, 'You', 3, index),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
      BuildContext context, IconData icon, String label, int tabIndex, int currentIndex) {
    final isSelected = currentIndex == tabIndex;
    final routes = ['/', '/practice', '/life', '/you'];

    return GestureDetector(
      onTap: () => context.go(routes[tabIndex]),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : AppColors.textTertiary,
              size: 24,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? AppColors.primary : AppColors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showQuickAdd(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const QuickAddSheet(),
    );
  }
}
