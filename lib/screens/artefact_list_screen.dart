import 'package:flutter/material.dart';
import '../data/db_helper.dart';
import '../main.dart';
import '../models/artefact.dart';
import 'artefact_form_screen.dart';

class ArtefactListScreen extends StatefulWidget {
  const ArtefactListScreen({super.key});

  @override
  State<ArtefactListScreen> createState() => _ArtefactListScreenState();
}

class _ArtefactListScreenState extends State<ArtefactListScreen> {
  late Future<List<Artefact>> _artefacts;

  @override
  void initState() {
    super.initState();
    _artefacts = DbHelper.instance.queryAll();
  }

  void _reload() {
    setState(() {
      _artefacts = DbHelper.instance.queryAll();
    });
  }

  Future<void> _openForm([Artefact? artefact]) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ArtefactFormScreen(artefact: artefact)),
    );
    if (mounted) _reload();
  }

  Future<void> _confirmDelete(Artefact a) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete artefact?'),
        content: Text(a.name),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete')),
        ],
      ),
    );
    if (ok != true) return;
    await DbHelper.instance.delete(a.id!);
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Artefacts · $studentId')),
      body: FutureBuilder<List<Artefact>>(
        future: _artefacts,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Could not load your records.'));
          }
          final items = snapshot.data!;
          if (items.isEmpty) {
            return const Center(child: Text('No artefacts yet. Tap + to add one.'));
          }
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, i) {
              final a = items[i];
              return ListTile(
                title: Text(a.name),
                subtitle: Text('${a.category}, ${a.origin}'),
                onTap: () => _openForm(a),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  tooltip: 'Delete',
                  onPressed: () => _confirmDelete(a),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        tooltip: 'Add artefact',
        child: const Icon(Icons.add),
      ),
    );
  }
}
