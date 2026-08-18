import 'package:equatable/equatable.dart';

import '../../../home/data/models/note.dart';

class UpdateNoteState extends Equatable {
  const UpdateNoteState({
    this.note,
    this.isLoading = false,
    this.isSaving = false,
    this.saveSuccess = false,
    this.error,
  });

  final Note? note;
  final bool isLoading;
  final bool isSaving;
  final bool saveSuccess;
  final String? error;

  UpdateNoteState copyWith({
    Note? note,
    bool? isLoading,
    bool? isSaving,
    bool? saveSuccess,
    String? error,
    bool clearError = false,
  }) {
    return UpdateNoteState(
      note: note ?? this.note,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      saveSuccess: saveSuccess ?? this.saveSuccess,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [
        note,
        isLoading,
        isSaving,
        saveSuccess,
        error,
      ];
}
