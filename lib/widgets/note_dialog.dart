import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/notes_provider.dart';

/// Ouvre la note de la leçon [lessonKey], préremplie si elle existe déjà.
Future<void> showNoteDialog(BuildContext context, String lessonKey) async {
  final notes = context.read<NotesProvider>();
  final text = await showDialog<String>(
    context: context,
    builder: (_) => _NoteDialog(initialText: notes.getNote(lessonKey)),
  );
  if (text != null) await notes.saveNote(lessonKey, text);
}

class _NoteDialog extends StatefulWidget {
  final String initialText;

  const _NoteDialog({required this.initialText});

  @override
  State<_NoteDialog> createState() => _NoteDialogState();
}

class _NoteDialogState extends State<_NoteDialog> {
  late final _controller = TextEditingController(text: widget.initialText);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.initialText.isEmpty ? 'Ajouter une note' : 'Modifier la note',
      ),
      content: TextField(
        controller: _controller,
        autofocus: true,
        minLines: 4,
        maxLines: 8,
        decoration: const InputDecoration(hintText: 'Votre note...'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: const Text('Sauvegarder'),
        ),
      ],
    );
  }
}
