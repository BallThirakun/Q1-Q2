import 'package:flutter/material.dart';

import '../models/book.dart';

/// Detail: shows one book.
/// P5 receives the Book in the constructor · "อ่านจบแล้ว" pops true to Home
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียด')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(book.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text('${book.pages} หน้า'),
            Text(book.finished ? 'สถานะ: อ่านจบแล้ว' : 'สถานะ: กำลังอ่าน'),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: book.finished ? null : () => Navigator.pop(context, true),
              child: const Text('อ่านจบแล้ว'),
            ),
          ],
        ),
      ),
    );
  }
}
