import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../data/lessons/lessons_data.dart';
import '../../data/exercises/exercises_data.dart';
import '../../data/projects/projects_data.dart';
import '../../data/documentation/documentation_data.dart';
import '../../data/glossary/glossary_data.dart';
import '../lessons/lesson_content_screen.dart';
import '../more/documentation_screen.dart';
import '../more/glossary_screen.dart';
import '../practice/exercise_screen.dart';
import '../projects/project_detail_screen.dart';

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

    final results = _query.trim().length >= 2 ? _searchAll() : <String, List<_SearchResult>>{};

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
      body: _query.trim().length < 2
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
                    'Tapez au moins 2 caractères',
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
                    'Aucun résultat pour "$_query"',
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
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => item.screen),
                                ),
                                leading: Icon(
                                  _getIconForCategory(entry.key),
                                  color: isRetro
                                      ? const Color(0xFF33FF33)
                                      : cs.primary,
                                  size: 20,
                                ),
                                title: Text(
                                  item.title,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: isRetro
                                        ? const Color(0xFF33FF33)
                                        : null,
                                  ),
                                ),
                                subtitle: Text(
                                  item.subtitle,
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

  Map<String, List<_SearchResult>> _searchAll() {
    final q = _query.trim().toLowerCase();
    bool matches(List<String> fields) =>
        fields.any((f) => f.toLowerCase().contains(q));

    final results = <String, List<_SearchResult>>{
      'Cours': [
        for (final key in LessonsData.allKeys)
          if (LessonsData.byKey(key) case final lesson?
              when matches([lesson.title, lesson.subtitle, ...lesson.tags]))
            _SearchResult(lesson.title, lesson.subtitle,
                LessonContentScreen(lessonId: key, lesson: lesson)),
      ],
      'Exercices': [
        for (final e in ExercisesData.all)
          if (matches([e.title, e.question]))
            _SearchResult(
                e.title, e.question, ExerciseScreen(initialExerciseId: e.id)),
      ],
      'Projets': [
        for (final p in getAllProjects())
          if (matches([p.title, p.description]))
            _SearchResult(
                p.title, p.description, ProjectDetailScreen(projectId: p.id)),
      ],
      'Documentation': [
        for (final c in DocumentationData.commands)
          if (matches([c.name, c.definition]))
            _SearchResult(
                c.name, c.definition, DocumentationScreen(initialQuery: c.name)),
      ],
      'Glossaire': [
        for (final t in GlossaryData.terms)
          if (matches([t.term, t.definition]))
            _SearchResult(
                t.term, t.definition, GlossaryScreen(initialQuery: t.term)),
      ],
    };
    return results..removeWhere((_, items) => items.isEmpty);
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
}

class _SearchResult {
  final String title;
  final String subtitle;
  final Widget screen;

  const _SearchResult(this.title, this.subtitle, this.screen);
}
