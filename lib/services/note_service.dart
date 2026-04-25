import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:diario_notas/database/app_database.dart';
import 'package:drift/drift.dart';

class NoteService {
  final AppDatabase _db;
  
  final CollectionReference _firestore =
      FirebaseFirestore.instance.collection('Sofia');

  NoteService(this._db);

  Stream<List<Note>> getNotes() => _db.watchAllNotes();

  Future<void> createNote(String title, String content) async {
    final now = DateTime.now();

    final id = await _db.insertNote(NotesCompanion(
      title: Value(title),
      content: Value(content),
      createdAt: Value(now),
    ));

    await _firestore.doc(id.toString()).set({
      'id': id,
      'title': title,
      'content': content,
      'createdAt': now.toIso8601String(),
    });
  }

  Future<void> updateNote(Note note, String newTitle, String newContent) async {
    final updated = note.copyWith(title: newTitle, content: newContent);

    await _db.updateNote(updated);

    await _firestore.doc(note.id.toString()).update({
      'title': newTitle,
      'content': newContent,
    });
  }
}