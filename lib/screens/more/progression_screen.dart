import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/progress_provider.dart';
import '../../core/constants/app_constants.dart';
import '../../data/lessons/lessons_data.dart';

class ProgressionScreen extends StatelessWidget {
  const ProgressionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final progress = Provider.of<ProgressProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Progression',
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall stats
            Card(
              color: isRetro ? const Color(0xFF111111) : cs.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Statistiques globales',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isRetro
                            ? const Color(0xFF33FF33)
                            : cs.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _StatItem(
                          label: 'Niveau',
                          value: '${progress.currentLevel}',
                          isRetro: isRetro,
                        ),
                        _StatItem(
                          label: 'Leçons',
                          value: '${progress.completedLessonsCount}',
                          isRetro: isRetro,
                        ),
                        _StatItem(
                          label: 'Exercices',
                          value: '${progress.completedExercisesCount}',
                          isRetro: isRetro,
                        ),
                        _StatItem(
                          label: 'Projets',
                          value: '${progress.completedProjectsCount}',
                          isRetro: isRetro,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Level progress
            Text(
              'Progression par niveau',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            ...List.generate(LessonsData.levels.length, (index) {
              final completed = progress.getLevelCompletedCount(index);
              final level = LessonsData.levels[index];
              final total = level.lessons.length;
              final ratio = total > 0 ? completed / total : 0.0;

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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                                child: Text(
                              index < AppConstants.totalLevels
                                  ? 'Niveau $index — ${level.name}'
                                  : level.name,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: isRetro ? const Color(0xFF33FF33) : null,
                              ),
                            )),
                            Text(
                              '$completed / $total',
                              style: TextStyle(
                                fontSize: 13,
                                color: isRetro
                                    ? const Color(0xFF33FF33)
                                        .withValues(alpha: 0.6)
                                    : cs.onSurface.withValues(alpha: 0.6),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: ratio,
                          backgroundColor: isRetro
                              ? const Color(0xFF33FF33).withValues(alpha: 0.1)
                              : cs.surfaceContainerHighest,
                          color: isRetro ? const Color(0xFF33FF33) : cs.primary,
                          minHeight: 8,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),

            const SizedBox(height: 12),

            // Exercises by level
            Text(
              'Exercices complétés',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              color: isRetro ? const Color(0xFF111111) : null,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _StatItem(
                      label: 'Totaux',
                      value: '${progress.totalExercises}',
                      isRetro: isRetro,
                    ),
                    _StatItem(
                      label: 'Complétés',
                      value: '${progress.completedExercisesCount}',
                      isRetro: isRetro,
                    ),
                    _StatItem(
                      label: 'Taux',
                      value:
                          '${progress.totalExercises > 0 ? ((progress.completedExercisesCount / progress.totalExercises) * 100).round() : 0}%',
                      isRetro: isRetro,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Projects completed
            Text(
              'Projets complétés',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              color: isRetro ? const Color(0xFF111111) : null,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _StatItem(
                      label: 'Mini-projets',
                      value: '${progress.completedMiniProjects}',
                      isRetro: isRetro,
                    ),
                    _StatItem(
                      label: 'Grands projets',
                      value: '${progress.completedGrandProjects}',
                      isRetro: isRetro,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Badges
            Text(
              'Badges',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: AppConstants.badges.map((badge) {
                final earned = progress.hasBadge(badge.id);
                return SizedBox(
                  width: 100,
                  child: Tooltip(
                    message: badge.description,
                    triggerMode: TooltipTriggerMode.tap,
                    child: Card(
                      color: isRetro ? const Color(0xFF111111) : null,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Opacity(
                              opacity: earned ? 1 : 0.25,
                              child: Text(
                                badge.icon,
                                style: const TextStyle(fontSize: 28),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              badge.name,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: earned
                                    ? (isRetro
                                        ? const Color(0xFF33FF33)
                                        : cs.onSurface)
                                    : (isRetro
                                        ? const Color(0xFF33FF33)
                                            .withValues(alpha: 0.3)
                                        : cs.onSurface.withValues(alpha: 0.3)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 16),

            // Challenges
            Text(
              'Challenges complétés',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              color: isRetro ? const Color(0xFF111111) : null,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _StatItem(
                      label: '5 min',
                      value: '${progress.completedChallenges(5)}',
                      isRetro: isRetro,
                    ),
                    _StatItem(
                      label: '10 min',
                      value: '${progress.completedChallenges(10)}',
                      isRetro: isRetro,
                    ),
                    _StatItem(
                      label: '30 min',
                      value: '${progress.completedChallenges(30)}',
                      isRetro: isRetro,
                    ),
                  ],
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

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final bool isRetro;

  const _StatItem({
    required this.label,
    required this.value,
    required this.isRetro,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: isRetro ? const Color(0xFF33FF33) : cs.primary,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isRetro
                ? const Color(0xFF33FF33).withValues(alpha: 0.6)
                : cs.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }
}
