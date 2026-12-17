import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/progress_provider.dart';
import '../../data/exercises/exercises_data.dart';
import '../../models/exercise.dart';

class ExerciseScreen extends StatefulWidget {
  /// Exercice à afficher en premier ; par défaut, le premier non réussi.
  final String? initialExerciseId;

  const ExerciseScreen({super.key, this.initialExerciseId});

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> {
  final List<Exercise> _exercises = ExercisesData.all;
  late int _currentIndex;
  int? _selectedAnswer;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    final progress = context.read<ProgressProvider>();
    final id = widget.initialExerciseId;
    final index = _exercises.indexWhere(
      (e) => id == null ? !progress.isExerciseCompleted(e.id) : e.id == id,
    );
    _currentIndex = index < 0 ? 0 : index;
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final progress = Provider.of<ProgressProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final exercise = _exercises[_currentIndex];
    final total = _exercises.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Exercices',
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
            // Progress indicator
            Row(
              children: [
                Text(
                  'Exercice ${_currentIndex + 1} / $total',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                  ),
                ),
                const Spacer(),
                Text(
                  exercise.difficulty,
                  style: TextStyle(
                    fontSize: 12,
                    color: isRetro ? const Color(0xFF33FF33) : cs.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: (_currentIndex + 1) / total,
              backgroundColor: isRetro
                  ? const Color(0xFF33FF33).withValues(alpha: 0.1)
                  : cs.surfaceContainerHighest,
              color: isRetro ? const Color(0xFF33FF33) : cs.primary,
            ),

            const SizedBox(height: 20),

            // Question
            Text(
              exercise.question,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),

            const SizedBox(height: 16),

            // Code block if present
            if (exercise.codeSnippet != null)
              Card(
                color: isRetro ? const Color(0xFF0A0A0A) : const Color(0xFF1E1E1E),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    exercise.codeSnippet!,
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 14,
                      color: isRetro
                          ? const Color(0xFF33FF33)
                          : const Color(0xFFD4D4D4),
                    ),
                  ),
                ),
              ),

            if (exercise.codeSnippet != null) const SizedBox(height: 16),

            // MCQ Options
            ...List.generate(exercise.options.length, (index) {
              final isSelected = _selectedAnswer == index;
              final isCorrect = index == exercise.correctIndex;
              Color? bgColor;
              if (_answered) {
                if (isCorrect) {
                  bgColor = isRetro
                      ? const Color(0xFF33FF33).withValues(alpha: 0.15)
                      : Colors.green.withValues(alpha: 0.2);
                } else if (isSelected && !isCorrect) {
                  bgColor = isRetro
                      ? const Color(0xFFFF6584).withValues(alpha: 0.15)
                      : Colors.red.withValues(alpha: 0.2);
                }
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  color: bgColor ?? (isRetro ? const Color(0xFF111111) : null),
                  child: RadioListTile<int>(
                    value: index,
                    groupValue: _selectedAnswer,
                    onChanged: _answered
                        ? null
                        : (val) {
                            setState(() {
                              _selectedAnswer = val;
                              _answered = true;
                              if (val == exercise.correctIndex) {
                                progress.completeExercise(exercise.id);
                              }
                            });
                          },
                    title: Text(
                      exercise.options[index],
                      style: TextStyle(
                        color: isRetro ? const Color(0xFF33FF33) : null,
                      ),
                    ),
                    activeColor: isRetro ? const Color(0xFF33FF33) : cs.primary,
                  ),
                ),
              );
            }),

            const SizedBox(height: 16),

            // Explanation
            if (_answered)
              Card(
                color: isRetro
                    ? const Color(0xFF33FF33).withValues(alpha: 0.05)
                    : cs.surfaceContainerHighest,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            _selectedAnswer == exercise.correctIndex
                                ? Icons.check_circle
                                : Icons.info,
                            color: _selectedAnswer == exercise.correctIndex
                                ? (isRetro ? const Color(0xFF33FF33) : Colors.green)
                                : (isRetro ? const Color(0xFFFFB000) : Colors.orange),
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _selectedAnswer == exercise.correctIndex
                                ? 'Correct !'
                                : 'Incorrect',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: _selectedAnswer == exercise.correctIndex
                                  ? (isRetro ? const Color(0xFF33FF33) : Colors.green)
                                  : (isRetro ? const Color(0xFFFFB000) : Colors.orange),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        exercise.explanation,
                        style: TextStyle(
                          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 20),

            // Next button
            if (_answered)
              Center(
                child: FilledButton(
                  onPressed: _currentIndex < total - 1
                      ? () {
                          setState(() {
                            _currentIndex++;
                            _selectedAnswer = null;
                            _answered = false;
                          });
                        }
                      : () => Navigator.maybePop(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: isRetro ? const Color(0xFF33FF33) : null,
                    foregroundColor: isRetro ? const Color(0xFF0A0A0A) : null,
                  ),
                  child: Text(_currentIndex < total - 1
                      ? 'Exercice suivant'
                      : 'Terminer'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
