import 'package:go_router/go_router.dart';
import 'screens/note_list_screen.dart';
import 'screens/note_form_screen.dart';
import 'screens/note_detail_screen.dart';
import 'models/note.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (_, __) => const NotesListScreen(),
      routes: [
        GoRoute(
          path: 'add',
          name: 'add',
          builder: (_, __) => const NoteFormScreen(),
        ),
        GoRoute(
          path: 'edit/:id',
          name: 'edit',
          builder: (context, state) {
            final note = state.extra as Note;
            return NoteFormScreen(existing: note);
          },
        ),
        GoRoute(
          path: 'detail/:id',
          name: 'detail',
          builder: (_, state) {
            final id = int.parse(state.pathParameters['id']!); // FIX
            return NoteDetailScreen(id: id);
          },
        ),
      ],
    ),
  ],
);
