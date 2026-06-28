import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  int _selectedTab = 0;
  final List<_InventoryItem> _items = [
    _InventoryItem('Milk', 2, 'litres', 'Dairy', 4, 1, AppColors.warning),
    _InventoryItem('Rice', 5, 'kg', 'Grains', 30, 3, AppColors.success),
    _InventoryItem('Cooking Oil', 1.5, 'litres', 'Cooking', 30, 2, AppColors.success),
    _InventoryItem('Eggs', 8, 'pcs', 'Dairy', 12, 6, AppColors.warning),
    _InventoryItem('Atta', 3, 'kg', 'Grains', 15, 2, AppColors.success),
    _InventoryItem('LPG Cylinder', 1, 'pcs', 'Utilities', 30, 5, AppColors.success),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Household'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: _showShoppingList,
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showAddItem,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildTabs(),
          Expanded(
            child: _selectedTab == 0 ? _buildItemsList() : _buildShoppingList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    final lowStock = _items.where((i) => i.status == AppColors.warning).length;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _tabChip('Items', _selectedTab == 0, () => setState(() => _selectedTab = 0)),
          const SizedBox(width: 8),
          _tabChip('Shopping List ($lowStock)', _selectedTab == 1, () => setState(() => _selectedTab = 1)),
        ],
      ),
    );
  }

  Widget _tabChip(String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? AppColors.primary : AppColors.border),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: selected ? Colors.white : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildItemsList() {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        return _itemCard(item, index);
      },
    );
  }

  Widget _itemCard(_InventoryItem item, int index) {
    final depletion = item.depletionText;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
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
              color: item.status.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(color: item.status, shape: BoxShape.circle),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                Text(
                  '${item.quantity} ${item.unit} left  ·  $depletion',
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          Row(
            children: [
              _qtyButton(Icons.remove, () {
                setState(() {
                  item.quantity = (item.quantity - 1).clamp(0.0, 999.0);
                  _updateStatus(item);
                });
              }),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  '${item.quantity.round()}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              _qtyButton(Icons.add, () {
                setState(() {
                  item.quantity += 1;
                  _updateStatus(item);
                });
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 18, color: AppColors.textSecondary),
      ),
    );
  }

  void _updateStatus(_InventoryItem item) {
    final ratio = item.usedPerWeek > 0 ? item.quantity / (item.usedPerWeek * 4) : 1.0;
    if (ratio <= 0.3) {
      item.status = AppColors.error;
    } else if (ratio <= 0.6) {
      item.status = AppColors.warning;
    } else {
      item.status = AppColors.success;
    }
  }

  Widget _buildShoppingList() {
    final lowItems = _items.where((i) => i.status != AppColors.success).toList();
    if (lowItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, size: 64, color: AppColors.success),
            const SizedBox(height: 16),
            Text('All stocked up!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            Text('Nothing to buy right now', style: TextStyle(color: AppColors.textSecondary)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: lowItems.length,
      itemBuilder: (context, index) {
        final item = lowItems[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: item.status.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              Icon(Icons.shopping_bag, color: item.status, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(item.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
              ),
              Text(
                'Buy more',
                style: TextStyle(fontSize: 12, color: item.status, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAddItem() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _AddItemSheet(
        onAdd: (name, qty, unit, category) {
          setState(() {
            _items.add(_InventoryItem(name, qty, unit, category, 30, 3, AppColors.success));
          });
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showShoppingList() {
    setState(() => _selectedTab = 1);
  }
}

class _InventoryItem {
  String name;
  double quantity;
  String unit;
  String category;
  int shelfLifeDays;
  int usedPerWeek;
  Color status;

  _InventoryItem(this.name, this.quantity, this.unit, this.category,
      this.shelfLifeDays, this.usedPerWeek, this.status);

  String get depletionText {
    final daysLeft = (quantity / usedPerWeek * 7).round();
    return 'runs out in ~$daysLeft days';
  }
}

class _AddItemSheet extends StatefulWidget {
  final Function(String, double, String, String) onAdd;
  const _AddItemSheet({required this.onAdd});

  @override
  State<_AddItemSheet> createState() => _AddItemSheetState();
}

class _AddItemSheetState extends State<_AddItemSheet> {
  final _nameController = TextEditingController();
  final _qtyController = TextEditingController(text: '1');
  String _unit = 'pcs';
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
          const Text('Add Item', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(hintText: 'Item name (e.g. Milk)'),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _qtyController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(hintText: 'Quantity'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _unit,
                  items: ['pcs', 'kg', 'litres', 'packets', 'dozen']
                      .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                      .toList(),
                  onChanged: (v) => setState(() => _unit = v!),
                  decoration: const InputDecoration(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _category,
            items: ['General', 'Dairy', 'Grains', 'Cooking', 'Utilities', 'Snacks']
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
                final name = _nameController.text.trim();
                final qty = double.tryParse(_qtyController.text) ?? 1;
                if (name.isNotEmpty) {
                  widget.onAdd(name, qty, _unit, _category);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('Add Item', style: TextStyle(fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }
}
