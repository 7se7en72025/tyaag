import 'package:flutter/material.dart';
import 'package:tyaag/core/theme/app_theme.dart';

class ReadingTrackerScreen extends StatefulWidget {
  const ReadingTrackerScreen({super.key});

  @override
  State<ReadingTrackerScreen> createState() => _ReadingTrackerScreenState();
}

class _ReadingTrackerScreenState extends State<ReadingTrackerScreen> {
  final List<_Book> _books = [
    _Book('Atomic Habits', 'James Clear', 320, 240, AppColors.success),
    _Book('The Almanack of Naval Ravikant', 'Eric Jorgenson', 242, 180, AppColors.warning),
    _Book('Bhagavad Gita', 'Multiple translations', 700, 350, AppColors.blockPrayer),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Reading'),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: _showAddBook),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _summaryCard(),
          const SizedBox(height: 20),
          Text('Currently Reading', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          ..._books.map((b) => _bookCard(b)),
          const SizedBox(height: 20),
          Text('This Month', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          _monthlyStats(),
        ],
      ),
    );
  }

  Widget _summaryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.blockStudy, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _stat('12', 'Books\nthis year'),
          _stat('3.2k', 'Pages\nread'),
          _stat('45min', 'Daily\navg'),
        ],
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        Text(label, textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12)),
      ],
    );
  }

  Widget _bookCard(_Book book) {
    final progress = book.pagesRead / book.totalPages;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: book.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.menu_book, color: book.color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(book.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                    Text(book.author, style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.surfaceVariant,
              color: book.color,
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${book.pagesRead}/${book.totalPages} pages',
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              Text('${(progress * 100).round()}%',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: book.color)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _monthlyStats() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          _statRow('Pages this month', '420'),
          _statRow('Books completed', '2'),
          _statRow('Reading streak', '14 days'),
          _statRow('Avg. session', '32 minutes'),
        ],
      ),
    );
  }

  Widget _statRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
          Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  void _showAddBook() {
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
            const Text('Add Book', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            const TextField(decoration: InputDecoration(hintText: 'Book title')),
            const SizedBox(height: 12),
            const TextField(decoration: InputDecoration(hintText: 'Author')),
            const SizedBox(height: 12),
            const TextField(keyboardType: TextInputType.number, decoration: InputDecoration(hintText: 'Total pages')),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity, height: 50,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                child: const Text('Add Book', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Book {
  final String title, author;
  final int totalPages, pagesRead;
  final Color color;
  _Book(this.title, this.author, this.totalPages, this.pagesRead, this.color);
}
