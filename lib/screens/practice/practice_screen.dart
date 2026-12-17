import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/progress_provider.dart';
import '../../core/routes/app_routes.dart';
import '../../data/projects/projects_data.dart';
import 'exercise_screen.dart';
import 'bug_hunter_screen.dart';
import 'challenge_screen.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final progress = Provider.of<ProgressProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pratique',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Entraînez-vous à coder en BASIC',
              style: TextStyle(
                color: isRetro
                    ? const Color(0xFF33FF33).withValues(alpha: 0.6)
                    : cs.onSurface.withValues(alpha: 0.6),
              ),
            ),

            const SizedBox(height: 20),

            // Exercises by level
            _PracticeCard(
              icon: Icons.quiz,
              title: 'Exercices par niveau',
              subtitle: '${progress.totalExercises} exercices • ${progress.completedExercisesCount} complétés',
              isRetro: isRetro,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ExerciseScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 12),

            // Bug Hunter
            _PracticeCard(
              icon: Icons.bug_report,
              title: 'Bug Hunter',
              subtitle: '${progress.bugsFound} bugs trouvés sur ${getBugHunterLevels().length}',
              isRetro: isRetro,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BugHunterScreen()),
                );
              },
            ),

            const SizedBox(height: 12),

            // Challenges
            Text(
              'Challenges',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: _ChallengeCard(
                    minutes: 5,
                    label: '5 min',
                    isRetro: isRetro,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ChallengeScreen(durationMinutes: 5),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ChallengeCard(
                    minutes: 10,
                    label: '10 min',
                    isRetro: isRetro,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ChallengeScreen(durationMinutes: 10),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ChallengeCard(
                    minutes: 30,
                    label: '30 min',
                    isRetro: isRetro,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ChallengeScreen(durationMinutes: 30),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Playground
            _PracticeCard(
              icon: Icons.play_arrow,
              title: 'Playground',
              subtitle: 'Écrivez, sauvegardez et exportez votre code BASIC',
              isRetro: isRetro,
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.playground);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PracticeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isRetro;
  final VoidCallback onTap;

  const _PracticeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isRetro,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      color: isRetro ? const Color(0xFF111111) : null,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: isRetro
              ? const Color(0xFF33FF33).withValues(alpha: 0.2)
              : cs.primaryContainer,
          child: Icon(
            icon,
            color: isRetro ? const Color(0xFF33FF33) : cs.primary,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isRetro ? const Color(0xFF33FF33) : null,
          ),
        ),
        subtitle: Text(
          subtitle,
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
        onTap: onTap,
      ),
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  final int minutes;
  final String label;
  final bool isRetro;
  final VoidCallback onTap;

  const _ChallengeCard({
    required this.minutes,
    required this.label,
    required this.isRetro,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      color: isRetro ? const Color(0xFF111111) : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(
                Icons.timer,
                color: isRetro ? const Color(0xFFFFB000) : cs.tertiary,
                size: 32,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
