import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<String> _favorites = {};
  final Set<String> _favoritedLessons = {};
  final Set<String> _favoritedDocs = {};

  Set<String> get favorites => _favorites;
  Set<String> get favoritedLessons => _favoritedLessons;
  Set<String> get favoritedDocs => _favoritedDocs;

  void loadFavorites() {
    final data = StorageService.getFavorites();
    _favorites.addAll(data);
    // Split by type prefix
    for (final id in data) {
      if (id.startsWith('lesson:')) _favoritedLessons.add(id.substring(7));
      if (id.startsWith('doc:')) _favoritedDocs.add(id.substring(4));
    }
    notifyListeners();
  }

  bool isFavorite(String id) => _favorites.contains(id);
  bool isLessonFavorited(String id) => _favorites.contains(id);
  bool isExerciseFavorited(String id) => _favorites.contains(id);
  bool isProjectFavorited(String id) => _favorites.contains(id);
  bool isCommandFavorited(String id) => _favorites.contains(id);
  bool isDocFavorited(String id) => _favorites.contains(id);

  Future<void> toggleFavorite(String id) async {
    if (_favorites.contains(id)) {
      _favorites.remove(id);
    } else {
      _favorites.add(id);
    }
    await StorageService.setFavorites(_favorites.toList());
    notifyListeners();
  }

  Future<void> toggleLessonFavorite(String id) async {
    final prefixedId = 'lesson:$id';
    if (_favorites.contains(prefixedId)) {
      _favorites.remove(prefixedId);
      _favoritedLessons.remove(id);
    } else {
      _favorites.add(prefixedId);
      _favoritedLessons.add(id);
    }
    await StorageService.setFavorites(_favorites.toList());
    notifyListeners();
  }

  Future<void> toggleExerciseFavorited(String id) => toggleFavorite(id);
  Future<void> toggleProjectFavorited(String id) => toggleFavorite(id);
  Future<void> toggleCommandFavorited(String id) => toggleFavorite(id);

  Future<void> toggleDocFavorite(String id) async {
    final prefixedId = 'doc:$id';
    if (_favorites.contains(prefixedId)) {
      _favorites.remove(prefixedId);
      _favoritedDocs.remove(id);
    } else {
      _favorites.add(prefixedId);
      _favoritedDocs.add(id);
    }
    await StorageService.setFavorites(_favorites.toList());
    notifyListeners();
  }
}
