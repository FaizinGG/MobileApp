import 'package:hive/hive.dart';
import '../models/note.dart';

class HiveService {
  static const String boxName = 'notesBox';

  Future<void> init() async {
    await Hive.openBox<Note>(boxName);
  }

  Box<Note> get box => Hive.box<Note>(boxName);

  List<Note> getAll() => box.values.toList();

  Note? getById(int key) => box.get(key);

  Future<int> add(Note note) => box.add(note);

  Future<void> update(int key, Note updated) => box.put(key, updated);

  Future<void> delete(int key) => box.delete(key);
}
