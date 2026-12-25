import 'package:flutter/material.dart';

import '../models/book.dart';
import '../validators.dart';

/// Add: a Form with two fields (title, pages) that use lib/validators.dart.
/// P2 error under each field; Save only when the form is valid
/// P4 Save pops a Book back to Home
/// P6 controllers are disposed in dispose()
class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _pagesCtrl = TextEditingController();

  @override
  void dispose() {
    _titleCtrl.dispose();
    _pagesCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final book = Book(_titleCtrl.text.trim(), int.parse(_pagesCtrl.text.trim()));
    Navigator.pop(context, book);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มหนังสือ')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleCtrl,
              decoration: const InputDecoration(labelText: 'ชื่อหนังสือ'),
              validator: validateTitle,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _pagesCtrl,
              decoration: const InputDecoration(labelText: 'จำนวนหน้า'),
              keyboardType: TextInputType.number,
              validator: validatePages,
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: const Text('บันทึก')),
          ],
        ),
      ),
    );
  }
}
