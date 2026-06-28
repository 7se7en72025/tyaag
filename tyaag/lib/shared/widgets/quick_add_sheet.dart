import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class QuickAddSheet extends StatefulWidget {
  const QuickAddSheet({super.key});

  @override
  State<QuickAddSheet> createState() => _QuickAddSheetState();
}

class _QuickAddSheetState extends State<QuickAddSheet> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  String? _parsedModule;
  String? _parsedItem;
  double? _parsedQuantity;

  final _recentChips = [
    ('Milk 1L', 'inventory'),
    ('Fajr done', 'spiritual'),
    ('₹200 expense', 'finance'),
    ('Gym 45min', 'habits'),
    ('Water 2 glasses', 'health'),
  ];

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _parseInput(String input) {
    final lower = input.toLowerCase().trim();

    // Simple pattern matching
    if (lower.contains('milk') || lower.contains('doodh') || lower.contains('rice') ||
        lower.contains('atta') || lower.contains('oil') || lower.contains('dal')) {
      setState(() {
        _parsedModule = 'inventory';
        _parsedItem = input;
        _parsedQuantity = _extractQuantity(lower);
      });
    } else if (lower.contains('fajr') || lower.contains('zuhr') || lower.contains('asr') ||
               lower.contains('maghrib') || lower.contains('isha') || lower.contains('puja') ||
               lower.contains('prayer') || lower.contains('namaz')) {
      setState(() {
        _parsedModule = 'spiritual';
        _parsedItem = input;
      });
    } else if (lower.contains('₹') || lower.contains('rs') || lower.contains('spent') ||
               lower.contains('expense') || lower.contains('income')) {
      setState(() {
        _parsedModule = 'finance';
        _parsedItem = input;
        _parsedQuantity = _extractQuantity(lower);
      });
    } else if (lower.contains('gym') || lower.contains('run') || lower.contains('walk') ||
               lower.contains('read') || lower.contains('study') || lower.contains('code')) {
      setState(() {
        _parsedModule = 'habits';
        _parsedItem = input;
      });
    } else {
      setState(() {
        _parsedModule = null;
        _parsedItem = null;
        _parsedQuantity = null;
      });
    }
  }

  double? _extractQuantity(String text) {
    final numRegex = RegExp(r'(\d+\.?\d*)');
    final match = numRegex.firstMatch(text);
    if (match != null) {
      return double.tryParse(match.group(1)!);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              Handle(),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Quick Add',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      onChanged: _parseInput,
                      style: const TextStyle(fontSize: 16),
                      decoration: InputDecoration(
                        hintText: 'doodh 1 litre, ₹50 spent, Fajr done...',
                        prefixIcon: const Icon(Icons.add_circle_outline, color: AppColors.primary),
                        suffixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.mic, color: AppColors.textTertiary),
                              onPressed: () {},
                            ),
                            IconButton(
                              icon: const Icon(Icons.camera_alt, color: AppColors.textTertiary),
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (_parsedModule != null) ...[
                      const SizedBox(height: 12),
                      _buildParsedPreview(),
                    ],
                    const SizedBox(height: 12),
                    Text(
                      'Recent',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _recentChips.length,
                  itemBuilder: (context, index) {
                    final chip = _recentChips[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceVariant,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          _getModuleIcon(chip.$2),
                          color: AppColors.textTertiary,
                          size: 20,
                        ),
                      ),
                      title: Text(chip.$1),
                      subtitle: Text(
                        chip.$2.toUpperCase(),
                        style: TextStyle(fontSize: 11, color: AppColors.textTertiary),
                      ),
                      trailing: const Icon(Icons.add_circle_outline, size: 20, color: AppColors.primary),
                      onTap: () {
                        _controller.text = chip.$1;
                        _parseInput(chip.$1);
                      },
                    );
                  },
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _parsedModule != null ? () => _confirm(context) : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        disabledBackgroundColor: AppColors.surfaceVariant,
                      ),
                      child: Text(
                        _parsedModule != null ? 'Add to ${_parsedModule!.toUpperCase()}' : 'Type something to add',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildParsedPreview() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(_getModuleIcon(_parsedModule!), color: AppColors.primary, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _parsedItem ?? '',
                  style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                ),
                if (_parsedQuantity != null)
                  Text(
                    'Qty: ${_parsedQuantity}',
                    style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                  ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _parsedModule!.toUpperCase(),
              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getModuleIcon(String module) {
    switch (module) {
      case 'inventory': return Icons.kitchen;
      case 'spiritual': return Icons.self_improvement;
      case 'finance': return Icons.account_balance_wallet;
      case 'habits': return Icons.check_circle;
      case 'health': return Icons.favorite;
      default: return Icons.add;
    }
  }

  void _confirm(BuildContext context) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added to ${_parsedModule!.toUpperCase()}: ${_parsedItem ?? _controller.text}'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class Handle extends StatelessWidget {
  const Handle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(top: 12),
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: AppColors.textTertiary.withOpacity(0.3),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}
