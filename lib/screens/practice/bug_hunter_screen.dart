import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/code_block.dart';
import '../../providers/progress_provider.dart';
import '../../data/projects/projects_data.dart';
import '../../models/bug_hunter_level.dart';

class BugHunterScreen extends StatefulWidget {
  const BugHunterScreen({super.key});

  @override
  State<BugHunterScreen> createState() => _BugHunterScreenState();
}

class _BugHunterScreenState extends State<BugHunterScreen> {
  int _currentIndex = 0;
  int? _selectedAnswer;
  bool _answered = false;
  int _score = 0;

  final List<BugHunterLevel> _bugs = getBugHunterLevels();

  /// Ordre d'affichage des réponses : dans les données, la bonne réponse est
  /// presque toujours la première. Mélangé une fois par niveau et par partie.
  late List<List<int>> _choiceOrders;

  @override
  void initState() {
    super.initState();
    _shuffleChoices();
  }

  void _shuffleChoices() {
    _choiceOrders = [
      for (final bug in _bugs)
        List.generate(bug.choices.length, (i) => i)..shuffle(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final progress = Provider.of<ProgressProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    if (_currentIndex >= _bugs.length) {
      return _buildResultScreen(context, isRetro, cs);
    }

    final bug = _bugs[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Bug Hunter',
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
            // Score and progress
            Row(
              children: [
                Icon(
                  Icons.bug_report,
                  color: isRetro ? const Color(0xFF33FF33) : cs.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Score: $_score / ${_bugs.length}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                  ),
                ),
                const Spacer(),
                Text(
                  '${_currentIndex + 1} / ${_bugs.length}',
                  style: TextStyle(
                    color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            LinearProgressIndicator(
              value: (_currentIndex + 1) / _bugs.length,
              backgroundColor: isRetro
                  ? const Color(0xFF33FF33).withValues(alpha: 0.1)
                  : cs.surfaceContainerHighest,
              color: isRetro ? const Color(0xFF33FF33) : cs.primary,
            ),

            const SizedBox(height: 12),

            // Difficulty badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: isRetro
                    ? const Color(0xFFFFB000).withValues(alpha: 0.15)
                    : Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                bug.difficulty,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isRetro ? const Color(0xFFFFB000) : Colors.orange,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Question
            Text(
              '${bug.title}\n${bug.bugDescription}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),

            const SizedBox(height: 12),

            // Code block
            Card(
              color: isRetro ? const Color(0xFF0A0A0A) : const Color(0xFF1E1E1E),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Icon(Icons.bug_report, size: 16, color: Colors.red.shade300),
                        const SizedBox(width: 8),
                        Text(
                          'Code à déboguer',
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1, color: Colors.grey),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      bug.buggyCode,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 14,
                        color: isRetro
                            ? const Color(0xFF33FF33)
                            : const Color(0xFFD4D4D4),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Options
            ..._choiceOrders[_currentIndex].map((index) {
              final isSelected = _selectedAnswer == index;
              final isCorrect = index == bug.correctIndex;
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
                              if (val == bug.correctIndex) {
                                _score++;
                                progress.addBugFound(bug.id);
                              }
                            });
                          },
                    title: Text(
                      bug.choices[index],
                      style: TextStyle(
                        fontSize: 13,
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
                      Text(
                        bug.explanation,
                        style: TextStyle(
                          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                        ),
                      ),
                      if (bug.fixedCode != bug.buggyCode) ...[
                        const SizedBox(height: 12),
                        CodeBlock(code: bug.fixedCode, label: 'Code corrigé'),
                      ],
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 20),

            // Next button
            if (_answered)
              Center(
                child: FilledButton(
                  onPressed: () {
                    setState(() {
                      _currentIndex++;
                      _selectedAnswer = null;
                      _answered = false;
                    });
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: isRetro ? const Color(0xFF33FF33) : null,
                    foregroundColor: isRetro ? const Color(0xFF0A0A0A) : null,
                  ),
                  child: Text(
                    _currentIndex < _bugs.length - 1 ? 'Suivant' : 'Voir les résultats',
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultScreen(BuildContext context, bool isRetro, ColorScheme cs) {
    final percentage = (_score / _bugs.length * 100).round();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Résultats',
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _score >= _bugs.length * 0.8
                    ? Icons.emoji_events
                    : Icons.star,
                size: 80,
                color: isRetro ? const Color(0xFF33FF33) : cs.primary,
              ),
              const SizedBox(height: 24),
              Text(
                'Score: $_score / ${_bugs.length}',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$percentage% de bonnes réponses',
                style: TextStyle(
                  fontSize: 16,
                  color: isRetro
                      ? const Color(0xFF33FF33).withValues(alpha: 0.7)
                      : cs.onSurface.withValues(alpha: 0.7),
                ),
              ),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: () {
                  setState(() {
                    _currentIndex = 0;
                    _selectedAnswer = null;
                    _answered = false;
                    _score = 0;
                    _shuffleChoices();
                  });
                },
                style: FilledButton.styleFrom(
                  backgroundColor: isRetro ? const Color(0xFF33FF33) : null,
                  foregroundColor: isRetro ? const Color(0xFF0A0A0A) : null,
                ),
                child: const Text('Recommencer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
