import 'package:flutter/material.dart';
import 'package:diario_notas/services/note_service.dart';

class AddNoteScreen extends StatefulWidget {
  final NoteService service;
  const AddNoteScreen({super.key, required this.service});
  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nueva nota')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Título'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _contentController,
            decoration: const InputDecoration(labelText: 'Contenido'),
            maxLines: 5,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              if (_titleController.text.isEmpty) return;
              await widget.service.createNote(
                _titleController.text,
                _contentController.text,
              );
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Guardar'),
          ),
        ]),
      ),
    );
  }
}