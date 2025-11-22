import 'package:flutter/material.dart';
import 'routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'repositories/note_repository.dart';
import 'blocs/note_bloc.dart';
import 'blocs/note_event.dart';
import 'injection.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = getIt<NoteRepository>();
    return BlocProvider(
      create: (_) => NoteBloc(repo)..add(LoadNotes()),
      child: MaterialApp.router(
        title: 'NoteApp',

        // 🔥 ILANGKE DEBUG BANNER
        debugShowCheckedModeBanner: false,

        theme: ThemeData(
          colorSchemeSeed: Colors.indigo,
          useMaterial3: true,
        ),
        routerConfig: router,
      ),
    );
  }
}
