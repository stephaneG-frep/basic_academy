import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/progress_provider.dart';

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

  final List<Map<String, dynamic>> _bugs = [
    {
      'code': '10 PRINT "Bonjour"\n20 PRINT "Monde"\nEND',
      'question': 'Quelle est l\'erreur dans ce code ?',
      'options': [
        'Il manque le numéro de ligne pour END',
        'PRINT n\'est pas un mot-clé BASIC',
        'Les guillemets sont incorrects',
        'Il n\'y a pas d\'erreur',
      ],
      'correctIndex': 0,
      'explanation': 'La ligne END doit avoir un numéro de ligne, par exemple: 30 END',
      'difficulty': 'Facile',
    },
    {
      'code': '10 LET X = 5\n20 LET Y = 10\n30 PRINT X + Y',
      'question': 'Ce code est-il correct ?',
      'options': [
        'Non, LET ne s\'utilise pas ainsi',
        'Non, PRINT ne peut pas afficher une expression',
        'Oui, ce code est correct',
        'Non, il manque END',
      ],
      'correctIndex': 2,
      'explanation': 'Ce code est correct. Il assigne des valeurs et les additionne.',
      'difficulty': 'Facile',
    },
    {
      'code': '10 FOR I = 1 TO 5\n20 PRINT I\n30 WEND',
      'question': 'Quelle est l\'erreur ?',
      'options': [
        'Il manque NEXT',
        'FOR ne peut pas aller de 1 à 5',
        'WEND est incorrect ici',
        'PRINT ne peut pas afficher une variable',
      ],
      'correctIndex': 0,
      'explanation': 'Une boucle FOR doit être fermée par NEXT, pas WEND. WEND est pour WHILE.',
      'difficulty': 'Moyen',
    },
    {
      'code': '10 INPUT "Entrez un nombre: ";N\n20 IF N > 10 THEN PRINT "Grand"\n30 END',
      'question': 'Ce code fonctionne-t-il ?',
      'options': [
        'Non, la syntaxe de IF est incorrecte',
        'Non, INPUT ne peut pas avoir de chaîne',
        'Oui, ce code est correct',
        'Non, il manque GOTO',
      ],
      'correctIndex': 2,
      'explanation': 'Ce code est correct. Il demande un nombre et vérifie s\'il est supérieur à 10.',
      'difficulty': 'Moyen',
    },
    {
      'code': '10 DIM A(5)\n20 FOR I = 1 TO 5\n30 LET A[I] = I * 2\n40 NEXT I\n50 PRINT A[3]\n60 END',
      'question': 'Quelle est l\'erreur ?',
      'options': [
        'On ne peut pas utiliser DIM avec FOR',
        'Les crochets sont incorrects pour les tableaux BASIC',
        'PRINT ne peut pas afficher un élément de tableau',
        'Il n\'y a pas d\'erreur',
      ],
      'correctIndex': 1,
      'explanation': 'En BASIC, les éléments de tableau s\'accessent avec des parenthèses: A(3) et non A[3].',
      'difficulty': 'Difficile',
    },
  ];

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
                bug['difficulty'],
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
              bug['question'],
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
                          'Code à débugger',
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
                      bug['code'],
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
            ...List.generate(bug['options'].length, (index) {
              final isSelected = _selectedAnswer == index;
              final isCorrect = index == bug['correctIndex'];
              Color? bgColor;
              if (_answered) {
                if (isCorrect) {
                  bgColor = isRetro
                      ? const Color(0xFF33FF33).withValues(alpha: 0.15)
                      : Colors.green.shade50;
                } else if (isSelected && !isCorrect) {
                  bgColor = isRetro
                      ? const Color(0xFFFF6584).withValues(alpha: 0.15)
                      : Colors.red.shade50;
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
                              if (val == bug['correctIndex']) {
                                _score++;
                              }
                            });
                          },
                    title: Text(
                      bug['options'][index],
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
                    : Colors.blue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    bug['explanation'],
                    style: TextStyle(
                      color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                    ),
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
