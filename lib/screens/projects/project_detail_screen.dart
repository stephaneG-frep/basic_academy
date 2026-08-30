import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/progress_provider.dart';
import '../../data/projects/projects_data.dart';

class ProjectDetailScreen extends StatefulWidget {
  final String projectId;

  const ProjectDetailScreen({super.key, required this.projectId});

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  bool _showHint = false;
  bool _showSolution = false;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final progress = Provider.of<ProgressProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final project = ProjectsData.getProject(widget.projectId);
    if (project == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Projet')),
        body: const Center(child: Text('Projet non trouvé')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          project.title,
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
            // Presentation
            Card(
              color: isRetro ? const Color(0xFF111111) : cs.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.description,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: isRetro
                            ? const Color(0xFF33FF33)
                            : cs.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Difficulty badge
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isRetro
                        ? const Color(0xFFFFB000).withValues(alpha: 0.15)
                        : Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.signal_cellular_alt,
                        size: 16,
                        color: isRetro ? const Color(0xFFFFB000) : Colors.orange,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        project.difficulty,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isRetro ? const Color(0xFFFFB000) : Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Skills
            Text(
              'Compétences',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: project.requiredSkills.map((skill) {
                return Chip(
                  label: Text(
                    skill,
                    style: TextStyle(
                      fontSize: 12,
                      color: isRetro ? const Color(0xFF33FF33) : null,
                    ),
                  ),
                  backgroundColor: isRetro
                      ? const Color(0xFF33FF33).withValues(alpha: 0.1)
                      : cs.surfaceContainerHighest,
                  side: BorderSide.none,
                );
              }).toList(),
            ),

            const SizedBox(height: 16),

            // Objective
            Text(
              'Objectif',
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
                child: Text(
                  project.objective,
                  style: TextStyle(
                    height: 1.5,
                    color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Specifications
            Text(
              'Spécifications',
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: project.specifications.map<Widget>((spec) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: 18,
                            color: isRetro ? const Color(0xFF33FF33) : cs.primary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              spec,
                              style: TextStyle(
                                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Steps
            Text(
              'Étapes',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            ...project.steps.asMap().entries.map((entry) {
              final i = entry.key;
              final step = entry.value;
              return Card(
                color: isRetro ? const Color(0xFF111111) : null,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: isRetro
                        ? const Color(0xFF33FF33).withValues(alpha: 0.2)
                        : cs.primaryContainer,
                    child: Text(
                      '${i + 1}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isRetro ? const Color(0xFF33FF33) : cs.onPrimaryContainer,
                      ),
                    ),
                  ),
                  title: Text(
                    step,
                    style: TextStyle(
                      color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                    ),
                  ),
                ),
              );
            }),

            const SizedBox(height: 16),

            // Hint
            Card(
              color: isRetro
                  ? const Color(0xFFFFB000).withValues(alpha: 0.1)
                  : Colors.orange.shade50,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.lightbulb_outline,
                      color: isRetro ? const Color(0xFFFFB000) : Colors.orange,
                    ),
                    title: Text(
                      _showHint ? 'Indice' : 'Voir l\'indice',
                      style: TextStyle(
                        color: isRetro ? const Color(0xFFFFB000) : Colors.orange.shade800,
                      ),
                    ),
                    trailing: Icon(
                      _showHint
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: isRetro ? const Color(0xFFFFB000) : Colors.orange,
                    ),
                    onTap: () => setState(() => _showHint = !_showHint),
                  ),
                  if (_showHint)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Text(
                        project.hint ?? '',
                        style: TextStyle(
                          color: isRetro ? const Color(0xFFFFB000) : Colors.orange.shade700,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Solution
            Card(
              color: isRetro ? const Color(0xFF111111) : null,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.code,
                      color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                    ),
                    title: Text(
                      _showSolution ? 'Solution' : 'Voir la solution',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: isRetro ? const Color(0xFF33FF33) : null,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_showSolution)
                          IconButton(
                            icon: Icon(
                              Icons.copy,
                              size: 20,
                              color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                            ),
                            onPressed: () {
                              Clipboard.setData(
                                ClipboardData(text: project.solution),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Solution copiée!')),
                              );
                            },
                          ),
                        Icon(
                          _showSolution
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                        ),
                      ],
                    ),
                    onTap: () => setState(() => _showSolution = !_showSolution),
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
                            project.solution,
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

            // Explanation
            Text(
              'Explication',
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
                child: Text(
                  project.explanation,
                  style: TextStyle(
                    height: 1.5,
                    color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Improvements
            Text(
              'Améliorations possibles',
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: project.improvements.map<Widget>((imp) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.arrow_right,
                            color: isRetro ? const Color(0xFF33FF33) : cs.primary,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              imp,
                              style: TextStyle(
                                color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Complete button
            Center(
              child: FilledButton.icon(
                onPressed: () {
                  progress.completeProject(project.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Projet marqué comme terminé!')),
                  );
                },
                icon: const Icon(Icons.check),
                label: const Text('Marquer comme terminé'),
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
