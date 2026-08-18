import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/hive/hive_config.dart';
import '../models/note.dart';
import 'note_repository.dart';

class NoteRepositoryImpl implements NoteRepository {
  NoteRepositoryImpl({Box<Note>? box})
      : _box = box ?? Hive.box<Note>(HiveConfig.notesBoxName);

  final Box<Note> _box;

  @override
  Future<List<Note>> getNotes() async {
    final notes = _box.values.toList();
    notes.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return notes;
  }

  @override
  Future<Note?> getNoteById(String id) async {
    return _box.get(id);
  }

  @override
  Future<void> saveNote(Note note) async {
    await _box.put(note.id, note);
  }

  @override
  Future<void> deleteNote(String id) async {
    await _box.delete(id);
  }

  @override
  Future<void> updateNote(Note note) async {
    await _box.put(note.id, note);
  }
}
