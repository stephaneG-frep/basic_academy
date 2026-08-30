import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/progress_provider.dart';
import '../../data/lessons/lessons_data.dart';
import 'lesson_detail_screen.dart';

class LessonsScreen extends StatelessWidget {
  const LessonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final progress = Provider.of<ProgressProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final levels = LessonsData.levels;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Cours',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final level = levels[index];
                final completedInLevel = progress.getLevelCompletedCount(index);
                final totalInLevel = level.lessons.length;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Card(
                    color: isRetro ? const Color(0xFF111111) : null,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: isRetro
                            ? const Color(0xFF33FF33).withValues(alpha: 0.2)
                            : cs.primaryContainer,
                        child: Text(
                          '$index',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isRetro ? const Color(0xFF33FF33) : cs.onPrimaryContainer,
                          ),
                        ),
                      ),
                      title: Text(
                        level.name,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isRetro ? const Color(0xFF33FF33) : null,
                        ),
                      ),
                      subtitle: Row(
                        children: [
                          Icon(
                            Icons.check_circle,
                            size: 14,
                            color: completedInLevel > 0
                                ? (isRetro ? const Color(0xFF33FF33) : cs.primary)
                                : cs.onSurface.withValues(alpha: 0.3),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '$completedInLevel / $totalInLevel leçons',
                            style: TextStyle(
                              color: isRetro
                                  ? const Color(0xFF33FF33).withValues(alpha: 0.6)
                                  : null,
                            ),
                          ),
                        ],
                      ),
                      trailing: Icon(
                        Icons.chevron_right,
                        color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => LessonDetailScreen(
                              levelIndex: index,
                              levelName: level.name,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
              childCount: levels.length,
            ),
          ),
        ],
      ),
    );
  }
}
