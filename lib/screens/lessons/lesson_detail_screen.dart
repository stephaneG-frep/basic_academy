import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/progress_provider.dart';
import '../../data/lessons/lessons_data.dart';
import '../../models/lesson.dart';
import 'lesson_content_screen.dart';

class LessonDetailScreen extends StatelessWidget {
  final int levelIndex;
  final String levelName;

  const LessonDetailScreen({
    super.key,
    required this.levelIndex,
    required this.levelName,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final progress = Provider.of<ProgressProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final lessons = LessonsData.levels[levelIndex].lessons;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          levelName,
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: lessons.length,
        itemBuilder: (context, index) {
          final lesson = lessons[index];
          final isCompleted = progress.isLessonCompleted('$levelIndex-$index');

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              color: isRetro ? const Color(0xFF111111) : null,
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: isCompleted
                      ? (isRetro ? const Color(0xFF33FF33) : cs.primary)
                      : (isRetro
                          ? const Color(0xFF33FF33).withValues(alpha: 0.1)
                          : cs.surfaceContainerHighest),
                  child: isCompleted
                      ? const Icon(Icons.check, color: Colors.white)
                      : Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: isCompleted
                                ? Colors.white
                                : (isRetro
                                    ? const Color(0xFF33FF33)
                                    : cs.onSurface),
                          ),
                        ),
                ),
                title: Text(
                  lesson.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isRetro ? const Color(0xFF33FF33) : null,
                  ),
                ),
                subtitle: Text(
                  lesson.subtitle,
                  style: TextStyle(
                    color: isRetro
                        ? const Color(0xFF33FF33).withValues(alpha: 0.6)
                        : null,
                  ),
                ),
                trailing: Icon(
                  Icons.chevron_right,
                  color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LessonContentScreen(
                        lessonId: '$levelIndex-$index',
                        lesson: lesson,
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
