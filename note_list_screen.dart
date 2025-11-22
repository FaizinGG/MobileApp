import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/note_bloc.dart';
import '../blocs/note_state.dart';
import '../blocs/note_event.dart';
import 'package:go_router/go_router.dart';

class NotesListScreen extends StatelessWidget {
  const NotesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Catatan")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.goNamed("add"),
        child: const Icon(Icons.add),
      ),
      body: BlocBuilder<NoteBloc, NoteState>(
        builder: (context, state) {
          if (state is NotesLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is NotesLoaded) {
            final notes = state.notes;

            if (notes.isEmpty) {
              return const Center(child: Text("Belum ada catatan"));
            }

            return ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return ListTile(
                  title: Text(note.title),
                  subtitle: Text(
                    note.content.length > 30
                        ? "${note.content.substring(0, 30)}..."
                        : note.content,
                  ),

                  // =====================
                  //  FIX GO_ROUTER v13
                  // =====================
                  onTap: () => context.goNamed(
                    'detail',
                    pathParameters: {
                      'id': note.key.toString(),
                    },
                  ),

                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      context.read<NoteBloc>().add(DeleteNote(note.key));
                    },
                  ),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
