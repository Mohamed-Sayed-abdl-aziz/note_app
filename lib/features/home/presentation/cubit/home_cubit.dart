import 'package:bloc/bloc.dart';

import '../../data/models/note.dart';
import '../../data/repositories/note_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeState());

  final NoteRepository _repository;

  Future<void> loadNotes() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final notes = await _repository.getNotes();
      emit(state.copyWith(notes: notes, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> addNote(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    final note = Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: trimmed,
      createdAt: DateTime.now(),
      dueDate: DateTime.now(),
    );
    await _repository.saveNote(note);
    await loadNotes();
  }

  Future<void> toggleNote(String id) async {
    final index = state.notes.indexWhere((note) => note.id == id);
    if (index == -1) return;

    final updated = state.notes[index].copyWith(
      isCompleted: !state.notes[index].isCompleted,
    );
    await _repository.updateNote(updated);
    await loadNotes();
  }

  Future<void> deleteNote(String id) async {
    await _repository.deleteNote(id);
    await loadNotes();
  }
}
