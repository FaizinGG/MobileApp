import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/note_repository.dart';
import 'note_event.dart';
import 'note_state.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  final NoteRepository repo;

  NoteBloc(this.repo) : super(NotesInitial()) {
    on<LoadNotes>((event, emit) async {
      emit(NotesLoading());
      try {
        final notes = await repo.fetchNotes();
        emit(NotesLoaded(notes));
      } catch (e) {
        emit(NotesError(e.toString()));
      }
    });

    on<AddNote>((event, emit) async {
      await repo.addNote(event.note);
      add(LoadNotes());
    });

    on<UpdateNote>((event, emit) async {
      await repo.editNote(event.note.key, event.note);
      add(LoadNotes());
    });

    on<DeleteNote>((event, emit) async {
      await repo.removeNote(event.key);
      add(LoadNotes());
    });
  }
}
