import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../data/lessons/lessons_data.dart';
import '../lessons/lesson_content_screen.dart';
import 'documentation_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final favorites = Provider.of<FavoritesProvider>(context);
    final isRetro = themeProvider.isRetro;
    final cs = Theme.of(context).colorScheme;

    final hasAny = favorites.favoritedLessons.isNotEmpty ||
        favorites.favoritedDocs.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Favoris',
          style: TextStyle(
            color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
          ),
        ),
        backgroundColor: isRetro ? const Color(0xFF0A0A0A) : cs.surface,
        iconTheme: IconThemeData(
          color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
        ),
      ),
      body: hasAny
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (favorites.favoritedLessons.isNotEmpty) ...[
                  Text(
                    'Leçons',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...favorites.favoritedLessons.map(
                    (lessonId) => Card(
                      color: isRetro ? const Color(0xFF111111) : null,
                      child: ListTile(
                        leading: Icon(
                          Icons.menu_book,
                          color: isRetro ? const Color(0xFF33FF33) : cs.primary,
                        ),
                        onTap: LessonsData.byKey(lessonId) == null
                            ? null
                            : () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => LessonContentScreen(
                                      lessonId: lessonId,
                                      lesson: LessonsData.byKey(lessonId)!,
                                    ),
                                  ),
                                ),
                        title: Text(
                          LessonsData.byKey(lessonId)?.title ?? lessonId,
                          style: TextStyle(
                            color: isRetro ? const Color(0xFF33FF33) : null,
                          ),
                        ),
                        trailing: IconButton(
                          icon: Icon(
                            Icons.favorite,
                            color: isRetro ? const Color(0xFFFF6584) : cs.error,
                          ),
                          onPressed: () =>
                              favorites.toggleLessonFavorite(lessonId),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                if (favorites.favoritedDocs.isNotEmpty) ...[
                  Text(
                    'Documentation',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isRetro ? const Color(0xFF33FF33) : cs.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...favorites.favoritedDocs.map(
                    (docName) => Card(
                      color: isRetro ? const Color(0xFF111111) : null,
                      child: ListTile(
                        leading: Icon(
                          Icons.code,
                          color: isRetro ? const Color(0xFF33FF33) : cs.primary,
                        ),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                DocumentationScreen(initialQuery: docName),
                          ),
                        ),
                        title: Text(
                          docName,
                          style: TextStyle(
                            fontFamily: 'monospace',
                            color: isRetro ? const Color(0xFF33FF33) : null,
                          ),
                        ),
                        trailing: IconButton(
                          icon: Icon(
                            Icons.favorite,
                            color: isRetro ? const Color(0xFFFF6584) : cs.error,
                          ),
                          onPressed: () => favorites.toggleDocFavorite(docName),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            )
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: isRetro
                        ? const Color(0xFF33FF33).withValues(alpha: 0.3)
                        : cs.onSurface.withValues(alpha: 0.3),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Aucun favori pour le moment',
                    style: TextStyle(
                      fontSize: 16,
                      color: isRetro
                          ? const Color(0xFF33FF33).withValues(alpha: 0.5)
                          : cs.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Appuyez sur ♡ pour ajouter des favoris',
                    style: TextStyle(
                      fontSize: 13,
                      color: isRetro
                          ? const Color(0xFF33FF33).withValues(alpha: 0.3)
                          : cs.onSurface.withValues(alpha: 0.3),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
