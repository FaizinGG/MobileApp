import '../data/hive_service.dart';
import '../models/note.dart';

class NoteRepository {
  final HiveService hive;

  NoteRepository(this.hive);

  Future<List<Note>> fetchNotes() async {
    return hive.getAll();
  }

  Future<Note?> fetchNoteById(int key) async {
    return hive.getById(key);
  }

  Future<int> addNote(Note note) async {
    return hive.add(note);   // FIX: sebelumnya addNote()
  }

  Future<void> editNote(int key, Note note) async {
    return hive.update(key, note);
  }

  Future<void> removeNote(int key) async {
    return hive.delete(key);
  }
}
