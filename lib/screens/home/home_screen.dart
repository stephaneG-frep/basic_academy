import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/progress_provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final progress = Provider.of<ProgressProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final totalLessons = 42;
    final completedLessons = progress.completedLessonsCount;
    final overallProgress = totalLessons > 0 ? completedLessons / totalLessons : 0.0;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Banner
            Card(
              color: isRetro ? const Color(0xFF111111) : cs.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bienvenue dans BASIC Academy',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: isRetro ? const Color(0xFF33FF33) : cs.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Apprenez le langage BASIC de zéro',
                      style: TextStyle(
                        fontSize: 14,
                        color: isRetro
                            ? const Color(0xFF33FF33).withValues(alpha: 0.7)
                            : cs.onPrimaryContainer.withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Progress bar
                    Row(
                      children: [
                        Expanded(
                          child: LinearProgressIndicator(
                            value: overallProgress,
                            backgroundColor: isRetro
                                ? const Color(0xFF33FF33).withValues(alpha: 0.1)
                                : cs.surfaceContainerHighest,
                            color: isRetro ? const Color(0xFF33FF33) : cs.primary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '${(overallProgress * 100).round()}%',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isRetro ? const Color(0xFF33FF33) : cs.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 18,
                          color: isRetro ? const Color(0xFFFFB000) : cs.tertiary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Niveau: ${progress.currentLevel}',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: isRetro ? const Color(0xFF33FF33) : cs.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Continue learning section
            Text(
              'Continuer mon apprentissage',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              color: isRetro ? const Color(0xFF111111) : null,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: isRetro
                      ? const Color(0xFF33FF33).withValues(alpha: 0.2)
                      : cs.primaryContainer,
                  child: Icon(
                    Icons.play_arrow,
                    color: isRetro ? const Color(0xFF33FF33) : cs.primary,
                  ),
                ),
                title: Text(
                  progress.lastLessonTitle ?? 'Les variables en BASIC',
                  style: TextStyle(
                    color: isRetro ? const Color(0xFF33FF33) : null,
                  ),
                ),
                subtitle: Text(
                  'Niveau ${progress.lastLessonLevel ?? 0} - Leçon ${progress.lastLessonIndex ?? 1}',
                  style: TextStyle(
                    color: isRetro
                        ? const Color(0xFF33FF33).withValues(alpha: 0.6)
                        : null,
                  ),
                ),
                trailing: FilledButton(
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.lessons),
                  style: FilledButton.styleFrom(
                    backgroundColor: isRetro ? const Color(0xFF33FF33) : null,
                    foregroundColor: isRetro ? const Color(0xFF0A0A0A) : null,
                  ),
                  child: const Text('Continuer'),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Stats grid 2x2
            Text(
              'Mes statistiques',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1.8,
              children: [
                _StatCard(
                  icon: Icons.menu_book,
                  label: 'Cours',
                  value: '$completedLessons',
                  isRetro: isRetro,
                ),
                _StatCard(
                  icon: Icons.quiz,
                  label: 'Exercices',
                  value: '${progress.completedExercisesCount}',
                  isRetro: isRetro,
                ),
                _StatCard(
                  icon: Icons.build,
                  label: 'Projets',
                  value: '${progress.completedProjectsCount}',
                  isRetro: isRetro,
                ),
                _StatCard(
                  icon: Icons.emoji_events,
                  label: 'Badges',
                  value: '${progress.earnedBadges}',
                  isRetro: isRetro,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Quick access grid
            Text(
              'Accès rapide',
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
              children: [
                _QuickAccessCard(
                  icon: Icons.school,
                  label: 'Cours',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.lessons),
                  isRetro: isRetro,
                ),
                _QuickAccessCard(
                  icon: Icons.play_arrow,
                  label: 'Playground',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.playground),
                  isRetro: isRetro,
                ),
                _QuickAccessCard(
                  icon: Icons.quiz,
                  label: 'Exercices',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.practice),
                  isRetro: isRetro,
                ),
                _QuickAccessCard(
                  icon: Icons.construction,
                  label: 'Mini-projets',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.projects),
                  isRetro: isRetro,
                ),
                _QuickAccessCard(
                  icon: Icons.menu_book,
                  label: 'Documentation',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.documentation),
                  isRetro: isRetro,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isRetro;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.isRetro,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      color: isRetro ? const Color(0xFF111111) : null,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Icon(
              icon,
              color: isRetro ? const Color(0xFF33FF33) : cs.primary,
              size: 28,
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: isRetro
                    ? const Color(0xFF33FF33).withValues(alpha: 0.6)
                    : cs.onSurface.withValues(alpha: 0.6),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAccessCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isRetro;

  const _QuickAccessCard({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isRetro,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final width = (MediaQuery.of(context).size.width - 44) / 2;
    return SizedBox(
      width: width,
      height: 90,
      child: Card(
        color: isRetro ? const Color(0xFF111111) : null,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: isRetro ? const Color(0xFF33FF33) : cs.primary,
                  size: 30,
                ),
                const SizedBox(height: 6),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
