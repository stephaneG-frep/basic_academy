import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/progress_provider.dart';
import '../../data/projects/projects_data.dart';
import '../../models/challenge.dart';
import '../../widgets/code_block.dart';

class ChallengeScreen extends StatefulWidget {
  final int durationMinutes;

  const ChallengeScreen({super.key, required this.durationMinutes});

  @override
  State<ChallengeScreen> createState() => _ChallengeScreenState();
}

class _ChallengeScreenState extends State<ChallengeScreen> {
  int? _selectedChallenge;
  bool _showSolution = false;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final progress = Provider.of<ProgressProvider>(context);
    final challenges = getAllChallenges()
        .where((c) => c.durationMinutes == widget.durationMinutes)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Challenge ${widget.durationMinutes} min',
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
      ),
      body: _selectedChallenge == null
          ? _buildChallengeList(challenges, progress, isRetro, cs)
          : _buildChallengeDetail(
              challenges[_selectedChallenge!], progress, isRetro, cs),
    );
  }

  Widget _buildChallengeList(
      List<Challenge> challenges, ProgressProvider progress, bool isRetro, ColorScheme cs) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: challenges.length,
      itemBuilder: (context, index) {
        final challenge = challenges[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Card(
            color: isRetro ? const Color(0xFF111111) : null,
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: isRetro
                    ? const Color(0xFF33FF33).withValues(alpha: 0.2)
                    : cs.primaryContainer,
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isRetro ? const Color(0xFF33FF33) : cs.onPrimaryContainer,
                  ),
                ),
              ),
              title: Text(
                challenge.title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isRetro ? const Color(0xFF33FF33) : null,
                ),
              ),
              subtitle: Text(
                challenge.difficulty,
                style: TextStyle(
                  fontSize: 12,
                  color: isRetro
                      ? const Color(0xFF33FF33).withValues(alpha: 0.6)
                      : null,
                ),
              ),
              trailing: Icon(
                progress.isChallengeCompleted(challenge.id)
                    ? Icons.check_circle
                    : Icons.chevron_right,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
              onTap: () {
                setState(() => _selectedChallenge = index);
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildChallengeDetail(
      Challenge challenge, ProgressProvider progress, bool isRetro, ColorScheme cs) {
    final isCompleted = progress.isChallengeCompleted(challenge.id);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back button
          TextButton.icon(
            onPressed: () {
              setState(() {
                _selectedChallenge = null;
                _showSolution = false;
              });
            },
            icon: const Icon(Icons.arrow_back),
            label: const Text('Retour aux défis'),
          ),

          const SizedBox(height: 8),

          // Title and difficulty
          Text(
            challenge.title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isRetro
                  ? const Color(0xFF33FF33).withValues(alpha: 0.15)
                  : cs.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${challenge.difficulty} • ${widget.durationMinutes} min',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isRetro ? const Color(0xFF33FF33) : cs.onPrimaryContainer,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Description
          Text(
            'Description',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            color: isRetro ? const Color(0xFF111111) : null,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                challenge.description,
                style: TextStyle(
                  height: 1.5,
                  color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Requirements
          Text(
            'À respecter',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          for (final requirement in challenge.requirements)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                '• $requirement',
                style: TextStyle(
                  color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                ),
              ),
            ),

          const SizedBox(height: 16),

          if (challenge.startingCode.isNotEmpty) ...[
            CodeBlock(code: challenge.startingCode, label: 'Code de départ'),
            const SizedBox(height: 16),
          ],

          // Hints
          Card(
            color: isRetro
                ? const Color(0xFFFFB000).withValues(alpha: 0.1)
                : Colors.orange.shade50,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.lightbulb,
                        color: isRetro ? const Color(0xFFFFB000) : Colors.orange,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Indices',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isRetro ? const Color(0xFFFFB000) : Colors.orange.shade800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    challenge.hints.map((h) => '• $h').join('\n'),
                    style: TextStyle(
                      color: isRetro ? const Color(0xFFFFB000) : Colors.orange.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Solution toggle
          Card(
            color: isRetro ? const Color(0xFF111111) : null,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(
                    Icons.lock_outline,
                    color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                  ),
                  title: Text(
                    _showSolution ? 'Solution' : 'Voir la solution',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: isRetro ? const Color(0xFF33FF33) : null,
                    ),
                  ),
                  trailing: Icon(
                    _showSolution
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                  ),
                  onTap: () {
                    setState(() => _showSolution = !_showSolution);
                  },
                ),
                if (_showSolution)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Card(
                      color: isRetro ? const Color(0xFF0A0A0A) : const Color(0xFF1E1E1E),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          challenge.solution,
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
                  ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          Center(
            child: FilledButton.icon(
              onPressed: isCompleted
                  ? null
                  : () => progress.completeChallenge(challenge.id),
              icon: const Icon(Icons.check),
              label: Text(isCompleted ? 'Challenge réussi' : 'Marquer comme réussi'),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
