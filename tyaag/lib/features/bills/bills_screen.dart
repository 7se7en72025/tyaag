import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class BillsScreen extends StatefulWidget {
  const BillsScreen({super.key});

  @override
  State<BillsScreen> createState() => _BillsScreenState();
}

class _BillsScreenState extends State<BillsScreen> {
  final List<_Bill> _bills = [
    _Bill('Electricity', 'BESCOM', 1800, DateTime.now().add(const Duration(days: 5)), false, AppColors.error),
    _Bill('Mobile Recharge', 'Jio', 599, DateTime.now().add(const Duration(days: 12)), false, AppColors.warning),
    _Bill('Internet', 'Airtel', 999, DateTime.now().add(const Duration(days: 18)), false, AppColors.warning),
    _Bill('House Rent', 'Landlord', 15000, DateTime.now().add(const Duration(days: 25)), false, AppColors.success),
    _Bill('Gym', 'Cult.fit', 2000, DateTime.now().add(const Duration(days: 30)), false, AppColors.success),
    _Bill('Gas Cylinder', 'Indane', 1100, DateTime.now().subtract(const Duration(days: 5)), true, AppColors.success),
  ];

  @override
  Widget build(BuildContext context) {
    final unpaid = _bills.where((b) => !b.paid).toList();
    final paid = _bills.where((b) => b.paid).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Bills & Dues'),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: _showAddBill),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _totalDueCard(),
          const SizedBox(height: 20),
          Text('Upcoming', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          ...unpaid.map((b) => _billTile(b)),
          if (paid.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text('Paid', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            ...paid.map((b) => _billTile(b)),
          ],
        ],
      ),
    );
  }

  Widget _totalDueCard() {
    final total = _bills.where((b) => !b.paid).fold(0.0, (s, b) => s + b.amount);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Text('Total Due', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
          const SizedBox(height: 4),
          Text(
            '₹${total.round()}',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.error),
          ),
          Text(
            '${_bills.where((b) => !b.paid).length} bills pending',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _billTile(_Bill bill) {
    final daysLeft = bill.dueDate.difference(DateTime.now()).inDays;
    final urgency = bill.paid
        ? AppColors.success
        : daysLeft <= 3
            ? AppColors.error
            : daysLeft <= 10
                ? AppColors.warning
                : AppColors.success;

    return Dismissible(
      key: Key(bill.name),
      direction: bill.paid ? DismissDirection.none : DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: AppColors.success,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(Icons.check, color: Colors.white),
      ),
      onDismissed: (_) {
        setState(() => bill.paid = true);
      },
      child: Opacity(
        opacity: bill.paid ? 0.6 : 1,
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: bill.paid ? AppColors.border : urgency.withValues(alpha: 0.3)),
          ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: urgency.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                bill.paid ? Icons.check_circle : Icons.receipt_long,
                color: urgency,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bill.name,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      decoration: bill.paid ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  Text(
                    bill.paid
                        ? 'Paid'
                        : daysLeft <= 0
                            ? 'Overdue by ${-daysLeft} days'
                            : '$daysLeft days left  ·  ${bill.biller}',
                    style: TextStyle(fontSize: 12, color: urgency),
                  ),
                ],
              ),
            ),
            Text(
              '₹${bill.amount.round()}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: bill.paid ? AppColors.textTertiary : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }

  void _showAddBill() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _AddBillSheet(
        onAdd: (name, amount, biller, dueDate) {
          setState(() {
            _bills.add(_Bill(name, biller, amount, dueDate, false, AppColors.success));
          });
          Navigator.pop(context);
        },
      ),
    );
  }
}

class _Bill {
  final String name;
  final String biller;
  final double amount;
  final DateTime dueDate;
  bool paid;
  final Color urgency;

  _Bill(this.name, this.biller, this.amount, this.dueDate, this.paid, this.urgency);
}

class _AddBillSheet extends StatefulWidget {
  final Function(String, double, String, DateTime) onAdd;
  const _AddBillSheet({required this.onAdd});

  @override
  State<_AddBillSheet> createState() => _AddBillSheetState();
}

class _AddBillSheetState extends State<_AddBillSheet> {
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _billerController = TextEditingController();
  DateTime _dueDate = DateTime.now().add(const Duration(days: 30));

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
          const Text('Add Bill', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          TextField(controller: _nameController, decoration: const InputDecoration(hintText: 'Bill name')),
          const SizedBox(height: 12),
          TextField(controller: _amountController, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Amount', prefixText: '₹ ')),
          const SizedBox(height: 12),
          TextField(controller: _billerController, decoration: const InputDecoration(hintText: 'Biller / Company')),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Due date'),
            subtitle: Text('${_dueDate.day}/${_dueDate.month}/${_dueDate.year}'),
            trailing: const Icon(Icons.calendar_today),
            onTap: () async {
              final date = await showDatePicker(context: context, initialDate: _dueDate, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
              if (date != null) setState(() => _dueDate = date);
            },
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                final name = _nameController.text.trim();
                final amount = double.tryParse(_amountController.text) ?? 0;
                if (name.isNotEmpty && amount > 0) {
                  widget.onAdd(name, amount, _billerController.text.trim(), _dueDate);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('Add Bill', style: TextStyle(fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }
}
