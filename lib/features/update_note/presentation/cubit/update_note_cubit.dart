import 'package:bloc/bloc.dart';

import '../../../home/data/repositories/note_repository.dart';
import 'update_note_state.dart';

class UpdateNoteCubit extends Cubit<UpdateNoteState> {
  UpdateNoteCubit(this._repository, this._noteId)
      : super(const UpdateNoteState());

  final NoteRepository _repository;
  final String _noteId;

  Future<void> loadNote() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final note = await _repository.getNoteById(_noteId);
      if (note == null) {
        emit(
          state.copyWith(
            isLoading: false,
            error: 'Note not found',
          ),
        );
        return;
      }
      emit(state.copyWith(note: note, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> saveNote(String title) async {
    final note = state.note;
    if (note == null) return;

    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      emit(state.copyWith(error: 'Title cannot be empty'));
      return;
    }

    emit(state.copyWith(isSaving: true, clearError: true, saveSuccess: false));
    try {
      await _repository.updateNote(note.copyWith(title: trimmed));
      emit(state.copyWith(isSaving: false, saveSuccess: true));
    } catch (e) {
      emit(state.copyWith(isSaving: false, error: e.toString()));
    }
  }
}
