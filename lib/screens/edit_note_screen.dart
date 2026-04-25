import 'package:flutter/material.dart';
import 'package:diario_notas/database/app_database.dart';
import 'package:diario_notas/services/note_service.dart';

class EditNoteScreen extends StatefulWidget {
  final NoteService service;
  final Note note;
  const EditNoteScreen({super.key, required this.service, required this.note});
  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note.title);
    _contentController = TextEditingController(text: widget.note.content);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editar nota')),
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
              await widget.service.updateNote(
                widget.note,
                _titleController.text,
                _contentController.text,
              );
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Actualizar'),
          ),
        ]),
      ),
    );
  }
}