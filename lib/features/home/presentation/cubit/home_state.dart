import 'package:equatable/equatable.dart';

import '../../data/models/note.dart';

class HomeState extends Equatable {
  const HomeState({
    this.notes = const [],
    this.isLoading = false,
    this.error,
  });

  final List<Note> notes;
  final bool isLoading;
  final String? error;

  List<Note> get todayNotes =>
      notes.where(_isDueToday).toList(growable: false);

  HomeState copyWith({
    List<Note>? notes,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return HomeState(
      notes: notes ?? this.notes,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }

  static bool _isDueToday(Note note) {
    final due = note.dueDate ?? note.createdAt;
    final now = DateTime.now();
    return due.year == now.year &&
        due.month == now.month &&
        due.day == now.day;
  }

  @override
  List<Object?> get props => [notes, isLoading, error];
}
