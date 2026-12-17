import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../data/exercises/exercises_data.dart';
import '../data/lessons/lessons_data.dart';
import '../data/projects/projects_data.dart';
import '../services/storage_service.dart';

/// Progression de l'utilisateur.
///
/// Les leçons sont identifiées par leur clé `niveau-position` (voir
/// [LessonsData.keyOf]) ; tous les autres éléments par leur `id`.
class ProgressProvider extends ChangeNotifier {
  static final Map<String, int> _challengeDurations = {
    for (final c in getAllChallenges()) c.id: c.durationMinutes,
  };
  static final Set<String> _exerciseIds =
      ExercisesData.all.map((e) => e.id).toSet();
  static final Set<String> _grandProjectIds =
      ProjectsData.grandProjects.map((p) => p.id).toSet();

  final Set<String> _lessons = {};
  final Set<String> _exercises = {};
  final Set<String> _projects = {};
  final Set<String> _challenges = {};
  final Set<String> _bugs = {};
  final Set<String> _badges = {};
  String _currentLessonId = '';

  int get totalLessons => LessonsData.totalLessons;
  int get totalExercises => _exerciseIds.length;

  int get completedLessonsCount => _lessons.length;
  int get completedExercisesCount => _exercises.length;
  int get completedProjectsCount => _projects.length;
  int get completedGrandProjects =>
      _projects.where(_grandProjectIds.contains).length;
  int get completedMiniProjects => _projects.length - completedGrandProjects;
  int get bugsFound => _bugs.length;
  int get earnedBadges => _badges.length;

  bool isLessonCompleted(String key) => _lessons.contains(key);
  bool isExerciseCompleted(String id) => _exercises.contains(id);
  bool isProjectCompleted(String id) => _projects.contains(id);
  bool isChallengeCompleted(String id) => _challenges.contains(id);
  bool hasBadge(String id) => _badges.contains(id);

  int completedChallenges(int minutes) =>
      _challenges.where((id) => _challengeDurations[id] == minutes).length;

  int getLevelCompletedCount(int level) =>
      _lessons.where((key) => key.startsWith('$level-')).length;

  bool _isLevelCompleted(int level) =>
      getLevelCompletedCount(level) >= LessonsData.levels[level].lessons.length;

  /// Premier niveau du cours qui n'est pas encore terminé.
  int get currentLevel {
    for (var level = 0; level < AppConstants.totalLevels; level++) {
      if (!_isLevelCompleted(level)) return level;
    }
    return AppConstants.totalLevels - 1;
  }

  /// Leçon à proposer pour « Continuer » : la première non terminée après la
  /// dernière leçon suivie, sinon la première non terminée du cours.
  /// `null` quand tout est terminé.
  String? get nextLessonKey {
    final keys = LessonsData.allKeys;
    final start = keys.indexOf(_currentLessonId) + 1;
    for (final key in [...keys.skip(start), ...keys.take(start)]) {
      if (!_lessons.contains(key)) return key;
    }
    return null;
  }

  void loadProgress() {
    _load('completedLessons', _lessons, LessonsData.allKeys.toSet());
    _load('completedExercises', _exercises, _exerciseIds);
    _load('completedProjects', _projects);
    _load('completedChallenges', _challenges);
    _load('foundBugs', _bugs);
    _load('unlockedBadges', _badges,
        AppConstants.badges.map((b) => b.id).toSet());
    final current = StorageService.getProgress('currentLessonId');
    _currentLessonId = current is String ? current : '';
    _unlockEarnedBadges();
    notifyListeners();
  }

  /// [valid] écarte les identifiants obsolètes (par exemple « all », que les
  /// premières versions enregistraient à la place de l'exercice).
  void _load(String key, Set<String> target, [Set<String>? valid]) {
    final raw = StorageService.getProgress(key);
    target.clear();
    if (raw is! List) return;
    target.addAll(raw
        .whereType<String>()
        .where((id) => valid == null || valid.contains(id)));
  }

  Future<void> completeLesson(String key) async {
    _currentLessonId = key;
    final saved = StorageService.setProgress('currentLessonId', key);
    await _complete('completedLessons', _lessons, key);
    await saved;
  }

  Future<void> completeExercise(String id) =>
      _complete('completedExercises', _exercises, id);

  Future<void> completeProject(String id) =>
      _complete('completedProjects', _projects, id);

  Future<void> completeChallenge(String id) =>
      _complete('completedChallenges', _challenges, id);

  Future<void> addBugFound(String id) => _complete('foundBugs', _bugs, id);

  Future<void> _complete(String key, Set<String> target, String id) async {
    target.add(id);
    _unlockEarnedBadges();
    notifyListeners();
    await StorageService.setProgress(key, target.toList());
    await StorageService.setProgress('unlockedBadges', _badges.toList());
  }

  void _unlockEarnedBadges() {
    final levels = List.generate(AppConstants.totalLevels, (i) => i);
    final earned = {
      'hello_world': _lessons.contains(LessonsData.keyOf('intro_04')),
      'first_variable': _lessons.contains(LessonsData.keyOf('fund_04')),
      'conditions_master': _isLevelCompleted(2),
      'loops_tamer': _isLevelCompleted(3),
      'bug_hunter': _bugs.length >= 5,
      'first_project': _projects.isNotEmpty,
      'ten_projects': completedMiniProjects >= 10,
      'explorer': levels.every((l) => getLevelCompletedCount(l) > 0),
      'master': _lessons.length >= totalLessons,
    };
    earned.forEach((id, unlocked) {
      if (unlocked) _badges.add(id);
    });
  }

  Future<void> resetProgress() async {
    final stores = {
      'completedLessons': _lessons,
      'completedExercises': _exercises,
      'completedProjects': _projects,
      'completedChallenges': _challenges,
      'foundBugs': _bugs,
      'unlockedBadges': _badges,
    };
    for (final store in stores.values) {
      store.clear();
    }
    _currentLessonId = '';
    notifyListeners();
    for (final key in stores.keys) {
      await StorageService.setProgress(key, []);
    }
    await StorageService.setProgress('currentLessonId', '');
  }
}
