import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/hive/hive_config.dart';
import 'features/home/data/repositories/note_repository.dart';
import 'features/home/data/repositories/note_repository_impl.dart';
import 'features/home/presentation/cubit/home_cubit.dart';
import 'features/home/presentation/views/home_screen.dart';
import 'features/update_note/presentation/cubit/update_note_cubit.dart';
import 'features/update_note/presentation/views/update_note_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveConfig.init();

  final repository = NoteRepositoryImpl();
  runApp(
    BlocProvider(
      create: (_) => HomeCubit(repository)..loadNotes(),
      child: NotesApp(repository: repository),
    ),
  );
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key, required this.repository});

  final NoteRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: HomeScreen.route,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case HomeScreen.route:
            return MaterialPageRoute(
              builder: (_) => const HomeScreen(),
            );
          case UpdateNoteScreen.route:
            final noteId = settings.arguments as String;
            return MaterialPageRoute(
              builder: (_) => BlocProvider(
                create: (_) => UpdateNoteCubit(repository, noteId)..loadNote(),
                child: UpdateNoteScreen(noteId: noteId),
              ),
            );
          default:
            return MaterialPageRoute(
              builder: (_) => const HomeScreen(),
            );
        }
      },
    );
  }
}
