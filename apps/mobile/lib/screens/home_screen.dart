import 'package:flutter/material.dart';
import 'package:northline/config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> rows = [];
  bool loading = true;
  @override
  void initState() { super.initState(); load(); }
  Future<void> load() async {
    if (!supabaseConfigured) { setState(() => loading = false); return; }
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    final data = await Supabase.instance.client.from('shipments').select().eq('user_id', user.id);
    setState(() { rows = List<Map<String, dynamic>>.from(data); loading = false; });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('JOBS')),
      body: loading ? const Center(child: CircularProgressIndicator()) : ListView(children: [
        for (final r in rows) ListTile(title: Text(r['ref'] as String), subtitle: Text('${r['origin']} → ${r['dest']}')),
      ]),
    );
  }
}
