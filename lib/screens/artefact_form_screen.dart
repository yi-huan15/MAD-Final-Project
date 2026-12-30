import 'package:flutter/material.dart';
import '../data/db_helper.dart';
import '../main.dart';
import '../models/artefact.dart';

class ArtefactFormScreen extends StatefulWidget {
  const ArtefactFormScreen({super.key, this.artefact});

  final Artefact? artefact; // null means "add", otherwise "edit"

  @override
  State<ArtefactFormScreen> createState() => _ArtefactFormScreenState();
}

class _ArtefactFormScreenState extends State<ArtefactFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.artefact?.name);
  late final _origin = TextEditingController(text: widget.artefact?.origin);
  late final _category = TextEditingController(text: widget.artefact?.category);
  late final _description =
      TextEditingController(text: widget.artefact?.description);
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _origin.dispose();
    _category.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    _saving = true;
    final record = Artefact(
      id: widget.artefact?.id,
      name: _name.text.trim(),
      origin: _origin.text.trim(),
      category: _category.text.trim(),
      description: _description.text.trim(),
    );
    if (record.id == null) {
      await DbHelper.instance.insert(record);
    } else {
      await DbHelper.instance.update(record);
    }
    if (mounted) Navigator.pop(context);
  }

  Widget _field(TextEditingController controller, String label, int max,
      {int lines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: lines,
        decoration: InputDecoration(
            labelText: label, border: const OutlineInputBorder()),
        validator: (value) {
          final text = value?.trim() ?? '';
          if (text.isEmpty) return '$label is required';
          if (text.length > max) return '$label must be $max characters or fewer';
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.artefact != null;
    return Scaffold(
      appBar: AppBar(
          title: Text('${editing ? 'Edit' : 'Add'} · $studentId')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _field(_name, 'Artefact name', 80),
              _field(_origin, 'Origin or community', 80),
              _field(_category, 'Category', 40),
              _field(_description, 'Description', 500, lines: 4),
              FilledButton(onPressed: _save, child: const Text('Save artefact')),
            ],
          ),
        ),
      ),
    );
  }
}
