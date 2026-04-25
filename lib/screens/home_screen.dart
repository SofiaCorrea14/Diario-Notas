import 'package:flutter/material.dart';
import 'package:diario_notas/database/app_database.dart';
import 'package:diario_notas/services/note_service.dart';
import 'add_note_screen.dart';
import 'edit_note_screen.dart';

class HomeScreen extends StatelessWidget {
  final NoteService service;
  const HomeScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mi Diario')),
      body: StreamBuilder<List<Note>>(
        stream: service.getNotes(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final notes = snapshot.data!;
          if (notes.isEmpty) {
            return const Center(child: Text('No hay notas aún. ¡Crea una!'));
          }
          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, i) {
              final note = notes[i];
              return ListTile(
                title: Text(note.title),
                subtitle: Text(note.content, maxLines: 1, overflow: TextOverflow.ellipsis),
                trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => EditNoteScreen(service: service, note: note),
                )),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.push(context, MaterialPageRoute(
          builder: (_) => AddNoteScreen(service: service),
        )),
      ),
    );
  }
}