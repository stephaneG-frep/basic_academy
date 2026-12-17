import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/progress_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../core/utils/lesson_content_parser.dart';
import '../../models/lesson.dart';
import '../../widgets/code_block.dart';
import '../../widgets/note_dialog.dart';

class LessonContentScreen extends StatelessWidget {
  final String lessonId;
  final Lesson lesson;

  const LessonContentScreen({
    super.key,
    required this.lessonId,
    required this.lesson,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final progress = Provider.of<ProgressProvider>(context);
    final favorites = Provider.of<FavoritesProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final isFavorited = favorites.isLessonFavorited(lessonId);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          lesson.title,
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
        actions: [
          IconButton(
            icon: Icon(
              isFavorited ? Icons.favorite : Icons.favorite_border,
              color: isFavorited
                  ? (isRetro ? const Color(0xFFFFB000) : cs.error)
                  : (isRetro ? const Color(0xFF33FF33) : cs.onSurface),
            ),
            onPressed: () => favorites.toggleLessonFavorite(lessonId),
          ),
          IconButton(
            icon: Icon(
              Icons.note_add_outlined,
              color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
            ),
            onPressed: () => showNoteDialog(context, lessonId),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int i = 0; i < lesson.sections.length; i++) ...[
              if (i > 0) const SizedBox(height: 24),
              _SectionTitle(
                title: lesson.sections[i].title,
                isRetro: isRetro,
              ),
              const SizedBox(height: 8),
              for (final block in parseLessonContent(lesson.sections[i].content))
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: block.isCode
                      ? CodeBlock(code: block.text)
                      : _ContentCard(
                          isRetro: isRetro,
                          child: Text(
                            block.text,
                            style: TextStyle(
                              fontSize: 15,
                              height: 1.6,
                              color: isRetro
                                  ? const Color(0xFF33FF33)
                                  : cs.onSurface,
                            ),
                          ),
                        ),
                ),
              if (lesson.sections[i].commonMistakes != null) ...[
                const SizedBox(height: 16),
                Card(
                  color: isRetro
                      ? const Color(0xFFFFB000).withValues(alpha: 0.1)
                      : Colors.orange.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.warning_amber,
                          color: isRetro ? const Color(0xFFFFB000) : Colors.orange,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Erreurs courantes',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: isRetro
                                      ? const Color(0xFFFFB000)
                                      : Colors.orange.shade800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                lesson.sections[i].commonMistakes!,
                                style: TextStyle(
                                  color: isRetro
                                      ? const Color(0xFFFFB000)
                                      : Colors.orange.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              if (lesson.sections[i].exercise != null) ...[
                const SizedBox(height: 16),
                Card(
                  color: isRetro ? const Color(0xFF111111) : null,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Exercice',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          lesson.sections[i].exercise!,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.5,
                            color: isRetro
                                ? const Color(0xFF33FF33)
                                : cs.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],

            const SizedBox(height: 30),

            Center(
              child: FilledButton.icon(
                onPressed: progress.isLessonCompleted(lessonId) ? null : () {
                  progress.completeLesson(lessonId);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Leçon terminée !')),
                  );
                },
                icon: const Icon(Icons.check),
                label: Text(progress.isLessonCompleted(lessonId)
                    ? 'Leçon terminée'
                    : 'Marquer comme terminée'),
                style: FilledButton.styleFrom(
                  backgroundColor: isRetro ? const Color(0xFF33FF33) : null,
                  foregroundColor: isRetro ? const Color(0xFF0A0A0A) : null,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final bool isRetro;

  const _SectionTitle({required this.title, required this.isRetro});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Text(
      title,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
      ),
    );
  }
}

class _ContentCard extends StatelessWidget {
  final Widget child;
  final bool isRetro;

  const _ContentCard({required this.child, required this.isRetro});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: isRetro ? const Color(0xFF111111) : null,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }
}


