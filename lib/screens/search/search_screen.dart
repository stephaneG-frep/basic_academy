import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../data/lessons/lessons_data.dart';
import '../../data/exercises/exercises_data.dart';
import '../../data/projects/projects_data.dart';
import '../../data/documentation/documentation_data.dart';
import '../../data/glossary/glossary_data.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final results = _query.length >= 2 ? _searchAll() : <String, List<dynamic>>{};

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          autofocus: true,
          onChanged: (v) => setState(() => _query = v),
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
          decoration: InputDecoration(
            hintText: 'Rechercher...',
            hintStyle: TextStyle(
              color: isRetro
                  ? const Color(0xFF33FF33).withValues(alpha: 0.4)
                  : cs.onSurface.withValues(alpha: 0.4),
            ),
            border: InputBorder.none,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
        actions: [
          if (_query.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                _searchController.clear();
                setState(() => _query = '');
              },
            ),
        ],
      ),
      body: _query.length < 2
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.search,
                    size: 64,
                    color: isRetro
                        ? const Color(0xFF33FF33).withValues(alpha: 0.2)
                        : cs.onSurface.withValues(alpha: 0.2),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Tapez au moins 2 caracteres',
                    style: TextStyle(
                      color: isRetro
                          ? const Color(0xFF33FF33).withValues(alpha: 0.4)
                          : cs.onSurface.withValues(alpha: 0.4),
                    ),
                  ),
                ],
              ),
            )
          : results.isEmpty
              ? Center(
                  child: Text(
                    'Aucun resultat pour "$_query"',
                    style: TextStyle(
                      color: isRetro
                          ? const Color(0xFF33FF33).withValues(alpha: 0.5)
                          : cs.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: results.entries.map((entry) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            entry.key,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isRetro
                                  ? const Color(0xFF33FF33)
                                  : cs.primary,
                            ),
                          ),
                        ),
                        ...entry.value.map((item) => Card(
                              color:
                                  isRetro ? const Color(0xFF111111) : null,
                              child: ListTile(
                                leading: Icon(
                                  _getIconForCategory(entry.key),
                                  color: isRetro
                                      ? const Color(0xFF33FF33)
                                      : cs.primary,
                                  size: 20,
                                ),
                                title: Text(
                                  _getTitleForItem(item),
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: isRetro
                                        ? const Color(0xFF33FF33)
                                        : null,
                                  ),
                                ),
                                subtitle: Text(
                                  _getSubtitleForItem(item),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isRetro
                                        ? const Color(0xFF33FF33)
                                            .withValues(alpha: 0.5)
                                        : null,
                                  ),
                                ),
                              ),
                            )),
                      ],
                    );
                  }).toList(),
                ),
    );
  }

  Map<String, List<dynamic>> _searchAll() {
    final q = _query.toLowerCase();
    final results = <String, List<dynamic>>{};

    // Search lessons
    final lessons = LessonsData.levels
        .expand((l) => l.lessons)
        .where((l) =>
            l.title.toLowerCase().contains(q) ||
            l.subtitle.toLowerCase().contains(q))
        .toList();
    if (lessons.isNotEmpty) results['Cours'] = lessons;

    // Search exercises
    final exercises = ExercisesData.all
        .where((e) => e.question.toLowerCase().contains(q))
        .toList();
    if (exercises.isNotEmpty) results['Exercices'] = exercises;

    // Search projects
    final mini = ProjectsData.miniProjects
        .where((p) => p.title.toLowerCase().contains(q))
        .toList();
    final grand = ProjectsData.grandProjects
        .where((p) => p.title.toLowerCase().contains(q))
        .toList();
    final projects = [...mini, ...grand];
    if (projects.isNotEmpty) results['Projets'] = projects;

    // Search documentation
    final docs = DocumentationData.commands
        .where((c) =>
            c.name.toLowerCase().contains(q) ||
            c.definition.toLowerCase().contains(q))
        .toList();
    if (docs.isNotEmpty) results['Documentation'] = docs;

    // Search glossary
    final terms = GlossaryData.terms
        .where((t) =>
            t.term.toLowerCase().contains(q) ||
            t.definition.toLowerCase().contains(q))
        .toList();
    if (terms.isNotEmpty) results['Glossaire'] = terms;

    return results;
  }

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Cours':
        return Icons.school;
      case 'Exercices':
        return Icons.quiz;
      case 'Projets':
        return Icons.construction;
      case 'Documentation':
        return Icons.code;
      case 'Glossaire':
        return Icons.library_books;
      default:
        return Icons.search;
    }
  }

  String _getTitleForItem(dynamic item) {
    if (item.title != null) return item.title;
    if (item.question != null) return item.question;
    if (item.name != null) return item.name;
    if (item.term != null) return item.term;
    return '';
  }

  String _getSubtitleForItem(dynamic item) {
    if (item.subtitle != null) return item.subtitle;
    if (item.definition != null) return item.definition;
    if (item.difficulty != null) return item.difficulty;
    return '';
  }
}
