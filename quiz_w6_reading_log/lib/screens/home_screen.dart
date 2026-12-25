import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// Home: shows the reading log.
/// P1 AppBar title contains studentId · empty-state text when the list is empty
/// P3 each row is a Row: CircleAvatar(pages) · title · status icon · counter
/// P4 FAB opens AddScreen and waits for the Book it pops
/// P5 tapping a row opens DetailScreen(book: ...) and waits for true
/// P6 the list lives only here (_books in this State)
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> _books = [];

  int get _finishedCount => _books.where((b) => b.finished).length;

  Future<void> _openAdd() async {
    final book = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || book == null) return;
    setState(() => _books.add(book));
  }

  Future<void> _openDetail(Book b) async {
    final done = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(book: b)),
    );
    if (!mounted || done != true) return;
    setState(() => b.finished = true);
  }

  Widget _bookRow(Book b) {
    return InkWell(
      onTap: () => _openDetail(b),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            CircleAvatar(child: Text('${b.pages}')),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                b.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  decoration: b.finished ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Icon(
              b.finished ? Icons.check_circle : Icons.menu_book,
              color: b.finished ? Colors.green : null,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text('อ่านจบ $_finishedCount/${_books.length} เล่ม'),
          ),
          Expanded(
            child: _books.isEmpty
                ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
                : ListView(
                    children: [for (final b in _books) _bookRow(b)],
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}
