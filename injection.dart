import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/note.dart';
import 'data/hive_service.dart';
import 'repositories/note_repository.dart';

final getIt = GetIt.instance;

Future<void> initInjection() async {
  await Hive.initFlutter();

  Hive.registerAdapter(NoteAdapter());

  final hive = HiveService();
  await hive.init();

  getIt.registerSingleton<HiveService>(hive);
  getIt.registerSingleton<NoteRepository>(NoteRepository(hive));
}
