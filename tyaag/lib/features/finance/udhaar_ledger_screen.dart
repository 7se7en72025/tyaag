import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class UdhaarLedgerScreen extends StatefulWidget {
  const UdhaarLedgerScreen({super.key});

  @override
  State<UdhaarLedgerScreen> createState() => _UdhaarLedgerScreenState();
}

class _UdhaarLedgerScreenState extends State<UdhaarLedgerScreen> {
  int _selectedTab = 0;
  final List<_UdhaarEntry> _entries = [
    _UdhaarEntry('Raj', 500, 'lent', 'Lunch money', DateTime.now().subtract(const Duration(days: 3)), false),
    _UdhaarEntry('Priya', 1200, 'borrowed', 'Books', DateTime.now().subtract(const Duration(days: 7)), false),
    _UdhaarEntry('Amit', 200, 'lent', 'Auto fare', DateTime.now().subtract(const Duration(days: 10)), true),
    _UdhaarEntry('Sneha', 3000, 'lent', 'Emergency', DateTime.now().subtract(const Duration(days: 15)), false),
    _UdhaarEntry('Vikram', 800, 'borrowed', 'Dinner', DateTime.now().subtract(const Duration(days: 20)), true),
  ];

  @override
  Widget build(BuildContext context) {
    final lentToMe = _entries.where((e) => e.direction == 'lent' && !e.settled).fold(0.0, (s, e) => s + e.amount);
    final iOwe = _entries.where((e) => e.direction == 'borrowed' && !e.settled).fold(0.0, (s, e) => s + e.amount);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Udhaar Ledger'),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: _showAddEntry),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _summaryRow(lentToMe, iOwe),
          const SizedBox(height: 20),
          _buildTabs(),
          const SizedBox(height: 12),
          ..._filteredEntries.map((e) => _entryTile(e)),
        ],
      ),
    );
  }

  Widget _summaryRow(double lent, double owed) {
    return Row(
      children: [
        _summaryCard('Owed to you', lent, AppColors.success, Icons.arrow_downward),
        const SizedBox(width: 12),
        _summaryCard('You owe', owed, AppColors.error, Icons.arrow_upward),
      ],
    );
  }

  Widget _summaryCard(String label, double amount, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 8),
            Text('₹${amount.round()}', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: color)),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Row(
      children: [
        _tabChip('All', 0),
        const SizedBox(width: 8),
        _tabChip('Lent', 1),
        const SizedBox(width: 8),
        _tabChip('Borrowed', 2),
        const SizedBox(width: 8),
        _tabChip('Settled', 3),
      ],
    );
  }

  Widget _tabChip(String label, int index) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
        ),
        child: Text(label, style: TextStyle(
          fontSize: 13, fontWeight: FontWeight.w500,
          color: isSelected ? Colors.white : AppColors.textSecondary,
        )),
      ),
    );
  }

  List<_UdhaarEntry> get _filteredEntries {
    switch (_selectedTab) {
      case 1: return _entries.where((e) => e.direction == 'lent' && !e.settled).toList();
      case 2: return _entries.where((e) => e.direction == 'borrowed' && !e.settled).toList();
      case 3: return _entries.where((e) => e.settled).toList();
      default: return _entries;
    }
  }

  Widget _entryTile(_UdhaarEntry entry) {
    final isLent = entry.direction == 'lent';
    return Opacity(
      opacity: entry.settled ? 0.5 : 1,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: entry.settled ? AppColors.border : (isLent ? AppColors.success : AppColors.error).withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: (isLent ? AppColors.success : AppColors.error).withValues(alpha: 0.1),
              child: Text(entry.contact[0], style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isLent ? AppColors.success : AppColors.error,
              )),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(entry.contact, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  Text(entry.reason, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${isLent ? '+' : '-'}₹${entry.amount.round()}',
                  style: TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w700,
                    color: entry.settled ? AppColors.textTertiary : (isLent ? AppColors.success : AppColors.error),
                  ),
                ),
                if (entry.settled)
                  const Text('Settled', style: TextStyle(fontSize: 11, color: AppColors.textTertiary))
                else
                  TextButton(
                    onPressed: () => _settleEntry(entry),
                    child: Text('Settle', style: TextStyle(fontSize: 12, color: isLent ? AppColors.success : AppColors.error)),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _settleEntry(_UdhaarEntry entry) {
    setState(() => entry.settled = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Settled with ${entry.contact}'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _showAddEntry() {
    final nameCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    final reasonCtrl = TextEditingController();
    String direction = 'lent';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
        builder: (context, setSheetState) => Container(
          padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 20),
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Add Udhaar', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _dirChip('Lent (you gave)', 'lent', direction, (v) => setSheetState(() => direction = v))),
                  const SizedBox(width: 8),
                  Expanded(child: _dirChip('Borrowed (you got)', 'borrowed', direction, (v) => setSheetState(() => direction = v))),
                ],
              ),
              const SizedBox(height: 12),
              TextField(controller: nameCtrl, decoration: const InputDecoration(hintText: 'Person name')),
              const SizedBox(height: 12),
              TextField(controller: amountCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Amount', prefixText: '₹ ')),
              const SizedBox(height: 12),
              TextField(controller: reasonCtrl, decoration: const InputDecoration(hintText: 'Reason (optional)')),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity, height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    final name = nameCtrl.text.trim();
                    final amount = double.tryParse(amountCtrl.text) ?? 0;
                    if (name.isNotEmpty && amount > 0) {
                      setState(() => _entries.insert(0,
                        _UdhaarEntry(name, amount, direction, reasonCtrl.text.trim(), DateTime.now(), false)));
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  child: const Text('Add', style: TextStyle(fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dirChip(String label, String value, String current, Function(String) onSelect) {
    final isSelected = current == value;
    return GestureDetector(
      onTap: () => onSelect(value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(child: Text(label, style: TextStyle(
          fontSize: 13, fontWeight: FontWeight.w500,
          color: isSelected ? Colors.white : AppColors.textSecondary,
        ))),
      ),
    );
  }
}

class _UdhaarEntry {
  final String contact;
  final double amount;
  final String direction;
  final String reason;
  final DateTime date;
  bool settled;
  _UdhaarEntry(this.contact, this.amount, this.direction, this.reason, this.date, this.settled);
}
