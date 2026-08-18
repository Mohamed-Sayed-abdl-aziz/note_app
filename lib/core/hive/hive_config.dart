import 'package:hive_flutter/hive_flutter.dart';

import '../../features/home/data/models/note.dart';
import '../../features/home/data/models/note_adapter.dart';

class HiveConfig {
  static const notesBoxName = 'notes';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(NoteAdapter());
    await Hive.openBox<Note>(notesBoxName);
  }
}
