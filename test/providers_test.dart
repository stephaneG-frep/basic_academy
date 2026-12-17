import 'package:basic_academy/core/constants/app_constants.dart';
import 'package:basic_academy/data/lessons/lessons_data.dart';
import 'package:basic_academy/data/projects/projects_data.dart';
import 'package:basic_academy/providers/favorites_provider.dart';
import 'package:basic_academy/providers/notes_provider.dart';
import 'package:basic_academy/providers/progress_provider.dart';
import 'package:basic_academy/providers/theme_provider.dart';
import 'package:basic_academy/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> initStorage([Map<String, Object> values = const {}]) async {
  SharedPreferences.setMockInitialValues(values);
  await StorageService.init();
}

void main() {
  setUp(initStorage);

  test('tous les badges peuvent être obtenus, et sont conservés', () async {
    final progress = ProgressProvider()..loadProgress();
    expect(progress.earnedBadges, 0);
    for (final key in LessonsData.allKeys) {
      await progress.completeLesson(key);
    }
    for (final project in ProjectsData.miniProjects.take(10)) {
      await progress.completeProject(project.id);
    }
    for (final bug in getBugHunterLevels().take(5)) {
      await progress.addBugFound(bug.id);
    }
    expect(AppConstants.badges.where((b) => !progress.hasBadge(b.id)), isEmpty);
    expect(progress.nextLessonKey, isNull);

    final reloaded = ProgressProvider()..loadProgress();
    expect(reloaded.earnedBadges, AppConstants.badges.length);
    expect(reloaded.bugsFound, 5);

    await reloaded.resetProgress();
    expect((ProgressProvider()..loadProgress()).earnedBadges, 0);
  });

  test('un même bug ne compte qu\'une fois', () async {
    final progress = ProgressProvider()..loadProgress();
    await progress.addBugFound('bh_01');
    await progress.addBugFound('bh_01');
    expect(progress.bugsFound, 1);
  });

  test('niveau et prochaine leçon suivent la progression', () async {
    final progress = ProgressProvider()..loadProgress();
    expect(progress.nextLessonKey, '0-0');
    for (var i = 0; i < LessonsData.levels.first.lessons.length; i++) {
      await progress.completeLesson('0-$i');
    }
    expect(progress.currentLevel, 1);
    expect(progress.nextLessonKey, '1-0');
  });

  test('projets et challenges sont comptés par type', () async {
    final progress = ProgressProvider()..loadProgress();
    await progress.completeProject('gp_01');
    await progress.completeProject('mp_01');
    await progress.completeChallenge('ch_01');
    expect(progress.completedGrandProjects, 1);
    expect(progress.completedMiniProjects, 1);
    expect(progress.completedChallenges(5), 1);
    expect(progress.completedChallenges(10), 0);
  });

  test('l\'ancien identifiant « all » est ignoré', () async {
    await initStorage({'progress_completedExercises': '["all"]'});
    expect((ProgressProvider()..loadProgress()).completedExercisesCount, 0);
  });

  test('favoris ajoutés, relus puis retirés', () async {
    final favorites = FavoritesProvider()..loadFavorites();
    await favorites.toggleLessonFavorite('1-0');
    expect(favorites.isLessonFavorited('1-0'), isTrue);
    final reloaded = FavoritesProvider()..loadFavorites();
    expect(reloaded.favoritedLessons, ['1-0']);
    await reloaded.toggleLessonFavorite('1-0');
    expect(reloaded.favoritedLessons, isEmpty);
  });

  test('notes enregistrées, relues puis supprimées', () async {
    await (NotesProvider()..loadNotes()).saveNote('1-0', 'Ma note');
    final notes = NotesProvider()..loadNotes();
    expect(notes.getNote('1-0'), 'Ma note');
    await notes.deleteNote('1-0');
    expect((NotesProvider()..loadNotes()).notes, isEmpty);
  });

  test('choisir un thème classique quitte le mode rétro', () async {
    final theme = ThemeProvider();
    await theme.setRetro(true);
    expect(ThemeProvider().isRetro, isTrue);
    await theme.setThemeMode(ThemeMode.dark);
    expect(ThemeProvider().isRetro, isFalse);
    expect(ThemeProvider().themeMode, ThemeMode.dark);
  });
}
