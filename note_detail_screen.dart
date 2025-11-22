import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../repositories/note_repository.dart';
import '../models/note.dart';
import 'package:go_router/go_router.dart';

class NoteDetailScreen extends StatefulWidget {
  final int id;
  const NoteDetailScreen({super.key, required this.id});

  @override
  State<NoteDetailScreen> createState() => _NoteDetailScreenState();
}

class _NoteDetailScreenState extends State<NoteDetailScreen> {
  Note? note;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final repo = GetIt.I<NoteRepository>();
    note = await repo.fetchNoteById(widget.id);
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Catatan"),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: note == null
                ? null
                : () => context.goNamed(
                      "edit",
                      pathParameters: {'id': '${note!.key}'}, // 🔥 FIX
                      extra: note, // buat kirim objek Note
                    ),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : note == null
              ? const Center(child: Text("Tidak ditemukan"))
              : Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(note!.title, style: const TextStyle(fontSize: 22)),
                      const SizedBox(height: 10),
                      Text(note!.content),
                    ],
                  ),
                ),
    );
  }
}
