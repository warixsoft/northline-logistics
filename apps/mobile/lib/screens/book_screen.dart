import 'package:flutter/material.dart';
import 'package:northline/config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BookScreen extends StatefulWidget {
  const BookScreen({super.key});
  @override
  State<BookScreen> createState() => _BookScreenState();
}
class _BookScreenState extends State<BookScreen> {
  final origin = TextEditingController(text: 'Tilbury');
  final dest = TextEditingController(text: 'Leeds');
  String? message;
  @override
  void dispose() { origin.dispose(); dest.dispose(); super.dispose(); }
  Future<void> submit() async {
    if (!supabaseConfigured) return;
    try {
      await Supabase.instance.client.rpc('book_shipment', params: {'origin': origin.text.trim(), 'dest': dest.text.trim()});
      setState(() => message = 'Stamped');
    } catch (e) { setState(() => message = e.toString()); }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BOOK')),
      body: ListView(padding: const EdgeInsets.all(24), children: [
        TextField(controller: origin, decoration: const InputDecoration(labelText: 'Origin')),
        TextField(controller: dest, decoration: const InputDecoration(labelText: 'Dest')),
        const SizedBox(height: 16),
        FilledButton(onPressed: submit, child: const Text('STAMP A REF')),
        if (message != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(message!)),
      ]),
    );
  }
}
