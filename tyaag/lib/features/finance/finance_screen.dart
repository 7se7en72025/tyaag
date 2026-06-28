import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class FinanceScreen extends StatefulWidget {
  const FinanceScreen({super.key});

  @override
  State<FinanceScreen> createState() => _FinanceScreenState();
}

class _FinanceScreenState extends State<FinanceScreen> {
  final List<_FinanceEntry> _entries = [
    _FinanceEntry('Groceries', 1200, 'expense', 'Shopping', DateTime.now().subtract(const Duration(days: 0))),
    _FinanceEntry('Milk delivery', 350, 'expense', 'Household', DateTime.now().subtract(const Duration(days: 1))),
    _FinanceEntry('Gym membership', 2000, 'expense', 'Health', DateTime.now().subtract(const Duration(days: 2))),
    _FinanceEntry('Freelance payment', 15000, 'income', 'Work', DateTime.now().subtract(const Duration(days: 3))),
    _FinanceEntry('Electricity bill', 1800, 'expense', 'Utilities', DateTime.now().subtract(const Duration(days: 4))),
    _FinanceEntry('Lent to Raj', 500, 'expense', 'Udhaar', DateTime.now().subtract(const Duration(days: 5))),
  ];

  @override
  Widget build(BuildContext context) {
    final totalExpense = _entries.where((e) => e.type == 'expense').fold(0.0, (s, e) => s + e.amount);
    final totalIncome = _entries.where((e) => e.type == 'income').fold(0.0, (s, e) => s + e.amount);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Finance'),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: _showAddEntry),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _summaryCard(totalIncome, totalExpense),
          const SizedBox(height: 20),
          Text('Recent', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          ..._entries.map((e) => _entryTile(e)),
        ],
      ),
    );
  }

  Widget _summaryCard(double income, double expense) {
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
      child: Column(
        children: [
          const Text('This Week', style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 4),
          Text(
            '₹${(income - expense).round()}',
            style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _summaryStat('Income', '+₹${income.round()}', Icons.arrow_upward, Colors.green.shade300),
              Container(width: 1, height: 40, color: Colors.white24),
              _summaryStat('Expense', '-₹${expense.round()}', Icons.arrow_downward, Colors.red.shade300),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryStat(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 4),
              Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.white60, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _entryTile(_FinanceEntry entry) {
    final isExpense = entry.type == 'expense';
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
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: (isExpense ? AppColors.error : AppColors.success).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              isExpense ? Icons.arrow_downward : Icons.arrow_upward,
              color: isExpense ? AppColors.error : AppColors.success,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                Text(entry.category, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
          ),
          Text(
            '${isExpense ? '-' : '+'}₹${entry.amount.round()}',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: isExpense ? AppColors.error : AppColors.success,
            ),
          ),
        ],
      ),
    );
  }

  void _showAddEntry() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _AddFinanceSheet(
        onAdd: (title, amount, type, category) {
          setState(() {
            _entries.insert(0, _FinanceEntry(title, amount, type, category, DateTime.now()));
          });
          Navigator.pop(context);
        },
      ),
    );
  }
}

class _FinanceEntry {
  final String title;
  final double amount;
  final String type;
  final String category;
  final DateTime date;
  _FinanceEntry(this.title, this.amount, this.type, this.category, this.date);
}

class _AddFinanceSheet extends StatefulWidget {
  final Function(String, double, String, String) onAdd;
  const _AddFinanceSheet({required this.onAdd});

  @override
  State<_AddFinanceSheet> createState() => _AddFinanceSheetState();
}

class _AddFinanceSheetState extends State<_AddFinanceSheet> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  String _type = 'expense';
  String _category = 'General';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 20),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Add Entry', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _typeChip('Expense', 'expense')),
              const SizedBox(width: 8),
              Expanded(child: _typeChip('Income', 'income')),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(hintText: 'Description'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: 'Amount (₹)', prefixText: '₹ '),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _category,
            items: ['General', 'Food', 'Transport', 'Shopping', 'Health', 'Utilities', 'Udhaar']
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (v) => setState(() => _category = v!),
            decoration: const InputDecoration(hintText: 'Category'),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                final title = _titleController.text.trim();
                final amount = double.tryParse(_amountController.text) ?? 0;
                if (title.isNotEmpty && amount > 0) {
                  widget.onAdd(title, amount, _type, _category);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('Add', style: TextStyle(fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _typeChip(String label, String value) {
    final isSelected = _type == value;
    return GestureDetector(
      onTap: () => setState(() => _type = value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
