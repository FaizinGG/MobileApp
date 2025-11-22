import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/note.dart';
import '../blocs/note_bloc.dart';
import '../blocs/note_event.dart';

class NoteFormScreen extends StatefulWidget {
  final Note? existing;

  const NoteFormScreen({super.key, this.existing});

  @override
  State<NoteFormScreen> createState() => _NoteFormScreenState();
}

class _NoteFormScreenState extends State<NoteFormScreen> {
  late TextEditingController titleC;
  late TextEditingController contentC;

  @override
  void initState() {
    super.initState();
    titleC = TextEditingController(text: widget.existing?.title ?? "");
    contentC = TextEditingController(text: widget.existing?.content ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.existing == null ? "Tambah" : "Edit")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: titleC, decoration: const InputDecoration(labelText: "Judul")),
            TextField(
              controller: contentC,
              maxLines: 5,
              decoration: const InputDecoration(labelText: "Konten"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (widget.existing == null) {
                  context.read<NoteBloc>().add(AddNote(
                        Note(title: titleC.text, content: contentC.text),
                      ));
                } else {
                  final updated = widget.existing!
                    ..title = titleC.text
                    ..content = contentC.text
                    ..updatedAt = DateTime.now();

                  context.read<NoteBloc>().add(UpdateNote(updated));
                }
                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            )
          ],
        ),
      ),
    );
  }
}
