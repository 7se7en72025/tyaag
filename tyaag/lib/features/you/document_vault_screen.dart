import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class DocumentVaultScreen extends StatefulWidget {
  const DocumentVaultScreen({super.key});

  @override
  State<DocumentVaultScreen> createState() => _DocumentVaultScreenState();
}

class _DocumentVaultScreenState extends State<DocumentVaultScreen> {
  String _selectedCategory = 'All';
  final List<_Document> _docs = [
    _Document('Aadhaar Card', 'ID', Icons.credit_card, DateTime(2025, 8, 15), AppColors.success),
    _Document('Passport', 'Travel', Icons.flight, DateTime(2026, 3, 20), AppColors.warning),
    _Document('Insurance Policy', 'Finance', Icons.shield, DateTime(2025, 12, 1), AppColors.warning),
    _Document('RC Book - Car', 'Vehicle', Icons.directions_car, DateTime(2026, 6, 15), AppColors.success),
    _Document('Driving License', 'ID', Icons.badge, DateTime(2027, 1, 10), AppColors.success),
    _Document('Property Deed', 'Legal', Icons.home, null, AppColors.success),
    _Document('PAN Card', 'ID', Icons.credit_card, null, AppColors.success),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Documents'),
        actions: [
          IconButton(icon: const Icon(Icons.camera_alt), onPressed: () {}),
          IconButton(icon: const Icon(Icons.add), onPressed: _showAddDoc),
        ],
      ),
      body: Column(
        children: [
          _buildCategoryFilter(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _filteredDocs.length,
              itemBuilder: (context, index) => _docTile(_filteredDocs[index]),
            ),
          ),
        ],
      ),
    );
  }

  List<_Document> get _filteredDocs {
    if (_selectedCategory == 'All') return _docs;
    return _docs.where((d) => d.category == _selectedCategory).toList();
  }

  Widget _buildCategoryFilter() {
    final categories = ['All', ..._docs.map((d) => d.category).toSet().toList()..sort()];
    return SizedBox(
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
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
                ),
                child: Center(
                  child: Text(cat, style: TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w500,
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                  )),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _docTile(_Document doc) {
    final isExpiring = doc.expiry != null && doc.expiry!.difference(DateTime.now()).inDays < 90;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isExpiring ? AppColors.warning.withOpacity(0.3) : AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: doc.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(doc.icon, color: doc.color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(doc.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                Text(doc.category, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
          ),
          if (doc.expiry != null) ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  isExpiring ? 'Expiring soon' : 'Valid',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: isExpiring ? AppColors.warning : AppColors.success),
                ),
                Text(
                  '${doc.expiry!.day}/${doc.expiry!.month}/${doc.expiry!.year}',
                  style: TextStyle(fontSize: 11, color: AppColors.textTertiary),
                ),
              ],
            ),
          ] else
            Icon(Icons.chevron_right, color: AppColors.textTertiary, size: 20),
        ],
      ),
    );
  }

  void _showAddDoc() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 20),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add Document', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            const TextField(decoration: InputDecoration(hintText: 'Document name')),
            const SizedBox(height: 12),
            const TextField(decoration: InputDecoration(hintText: 'Category')),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.camera_alt, color: AppColors.primary),
              title: const Text('Scan document'),
              subtitle: const Text('Take a photo to store'),
              onTap: () {},
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity, height: 50,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                child: const Text('Add Document', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Document {
  final String name, category;
  final IconData icon;
  final DateTime? expiry;
  final Color color;
  _Document(this.name, this.category, this.icon, this.expiry, this.color);
}
