import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/notes_provider.dart';
import '../../data/lessons/lessons_data.dart';
import '../../widgets/note_dialog.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final provider = Provider.of<NotesProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final notes = provider.notes.entries.toList();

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
                                  LessonsData.byKey(note.key)?.title ?? note.key,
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
                                  showNoteDialog(context, note.key);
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
                                  provider.deleteNote(note.key);
                                },
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            note.value,
                            style: TextStyle(
                              color: isRetro ? const Color(0xFF33FF33) : null,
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
}
