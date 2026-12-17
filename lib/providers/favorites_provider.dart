import 'package:flutter/material.dart';
import '../services/storage_service.dart';

/// Favoris, stockés avec un préfixe par type : `lesson:1-0`, `doc:PRINT`.
class FavoritesProvider extends ChangeNotifier {
  static const _lessonPrefix = 'lesson:';
  static const _docPrefix = 'doc:';

  final Set<String> _favorites = {};

  List<String> get favoritedLessons => _withPrefix(_lessonPrefix);
  List<String> get favoritedDocs => _withPrefix(_docPrefix);

  List<String> _withPrefix(String prefix) => _favorites
      .where((id) => id.startsWith(prefix))
      .map((id) => id.substring(prefix.length))
      .toList();

  void loadFavorites() {
    _favorites
      ..clear()
      ..addAll(StorageService.getFavorites());
    notifyListeners();
  }

  bool isLessonFavorited(String id) => _favorites.contains('$_lessonPrefix$id');
  bool isDocFavorited(String name) => _favorites.contains('$_docPrefix$name');

  Future<void> toggleLessonFavorite(String id) => _toggle('$_lessonPrefix$id');
  Future<void> toggleDocFavorite(String name) => _toggle('$_docPrefix$name');

  Future<void> _toggle(String key) async {
    if (!_favorites.remove(key)) _favorites.add(key);
    notifyListeners();
    await StorageService.setFavorites(_favorites.toList());
  }
}
