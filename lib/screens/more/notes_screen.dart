import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/progress_provider.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final progress = Provider.of<ProgressProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final notes = progress.notes;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Notes',
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
      ),
      body: notes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.note_alt_outlined,
                    size: 64,
                    color: isRetro
                        ? const Color(0xFF33FF33).withValues(alpha: 0.3)
                        : cs.onSurface.withValues(alpha: 0.3),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Aucune note pour le moment',
                    style: TextStyle(
                      fontSize: 16,
                      color: isRetro
                          ? const Color(0xFF33FF33).withValues(alpha: 0.5)
                          : cs.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Ajoutez des notes depuis les leçons',
                    style: TextStyle(
                      fontSize: 13,
                      color: isRetro
                          ? const Color(0xFF33FF33).withValues(alpha: 0.3)
                          : cs.onSurface.withValues(alpha: 0.3),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    color: isRetro ? const Color(0xFF111111) : null,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.menu_book,
                                size: 16,
                                color: isRetro
                                    ? const Color(0xFF33FF33)
                                    : cs.primary,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  note.lessonId,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: isRetro
                                        ? const Color(0xFF33FF33)
                                        : cs.primary,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.edit,
                                  size: 18,
                                  color: isRetro
                                      ? const Color(0xFF33FF33)
                                      : cs.onSurface,
                                ),
                                onPressed: () {
                                  _showEditDialog(context, progress, note);
                                },
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                              ),
                              const SizedBox(width: 12),
                              IconButton(
                                icon: Icon(
                                  Icons.delete,
                                  size: 18,
                                  color: isRetro
                                      ? const Color(0xFFFF6584)
                                      : cs.error,
                                ),
                                onPressed: () {
                                  progress.deleteNote(note.id);
                                },
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            note.text,
                            style: TextStyle(
                              color: isRetro ? const Color(0xFF33FF33) : null,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            note.date.toString().split(' ')[0],
                            style: TextStyle(
                              fontSize: 11,
                              color: isRetro
                                  ? const Color(0xFF33FF33).withValues(alpha: 0.4)
                                  : cs.onSurface.withValues(alpha: 0.4),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }

  void _showEditDialog(BuildContext context, ProgressProvider progress, note) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    final isRetro = themeProvider.isRetro;
    final ctrl = TextEditingController(text: note.text);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isRetro ? const Color(0xFF111111) : null,
        title: Text(
          'Modifier la note',
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : null,
          ),
        ),
        content: TextField(
          controller: ctrl,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Votre note...',
            hintStyle: TextStyle(
              color: isRetro
                  ? const Color(0xFF33FF33).withValues(alpha: 0.4)
                  : null,
            ),
          ),
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : null,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () {
              progress.updateNote(note.id, ctrl.text);
              Navigator.pop(ctx);
            },
            child: const Text('Sauvegarder'),
          ),
        ],
      ),
    );
  }
}
