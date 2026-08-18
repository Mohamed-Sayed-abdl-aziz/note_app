import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/note.dart';
import '../../cubit/home_cubit.dart';

class NoteListItem extends StatelessWidget {
  const NoteListItem({
    super.key,
    required this.note,
    required this.onTap,
  });

  final Note note;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: note.isCompleted,
        onChanged: (_) => context.read<HomeCubit>().toggleNote(note.id),
      ),
      title: InkWell(
        onTap: onTap,
        child: Text(
          note.title,
          style: TextStyle(
            decoration: note.isCompleted ? TextDecoration.lineThrough : null,
          ),
        ),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete_outline),
        onPressed: () => context.read<HomeCubit>().deleteNote(note.id),
      ),
    );
  }
}
