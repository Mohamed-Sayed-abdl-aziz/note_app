import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../update_note/presentation/views/update_note_screen.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import 'widgets/note_list_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String route = 'HomeScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notes')),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.error != null) {
            return Center(child: Text(state.error!));
          }
          if (state.notes.isEmpty) {
            return const Center(child: Text('No notes yet'));
          }
          return ListView.builder(
            itemCount: state.notes.length,
            itemBuilder: (_, index) {
              final note = state.notes[index];
              return NoteListItem(
                note: note,
                onTap: () => _openUpdateNote(context, note.id),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddNoteDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _openUpdateNote(BuildContext context, String noteId) async {
    final updated = await Navigator.pushNamed<bool>(
      context,
      UpdateNoteScreen.route,
      arguments: noteId,
    );
    if (updated == true && context.mounted) {
      await context.read<HomeCubit>().loadNotes();
    }
  }

  void _showAddNoteDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('New note'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Add a new note',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              context.read<HomeCubit>().addNote(controller.text);
              Navigator.pop(dialogContext);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
