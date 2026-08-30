import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class Note {
  final String id;
  final String lessonId;
  final String text;
  final DateTime date;

  Note({
    required this.id,
    required this.lessonId,
    required this.text,
    required this.date,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'lessonId': lessonId,
    'text': text,
    'date': date.toIso8601String(),
  };

  factory Note.fromMap(Map<String, dynamic> map) => Note(
    id: map['id'],
    lessonId: map['lessonId'],
    text: map['text'],
    date: DateTime.parse(map['date']),
  );
}

class ProgressProvider extends ChangeNotifier {
  final Set<String> _completedLessons = {};
  final Set<String> _completedExercises = {};
  final Set<String> _completedProjects = {};
  final Set<String> _completedChallenges = {};
  final Set<String> _unlockedBadges = {};
  final List<Note> _notes = [];
  String _currentLessonId = '';
  int _currentLevel = 0;
  int _bugsFound = 0;

  Set<String> get completedLessons => _completedLessons;
  Set<String> get completedExercises => _completedExercises;
  Set<String> get completedProjects => _completedProjects;
  Set<String> get completedChallenges => _completedChallenges;
  Set<String> get unlockedBadges => _unlockedBadges;
  List<Note> get notes => _notes;
  String get currentLessonId => _currentLessonId;
  int get currentLevel => _currentLevel;
  int get bugsFound => _bugsFound;

  int get completedLessonsCount => _completedLessons.length;
  int get completedExercisesCount => _completedExercises.length;
  int get completedProjectsCount => _completedProjects.length;
  int get totalExercises => 40;
  int get earnedBadges => _unlockedBadges.length;

  String? get lastLessonTitle => _currentLessonId.isNotEmpty ? _currentLessonId : null;
  int? get lastLessonLevel => _currentLevel > 0 ? _currentLevel : null;
  int? get lastLessonIndex => _currentLessonId.isNotEmpty ? 1 : null;

  int get completedMiniProjects {
    return _completedProjects.where((id) => !id.startsWith('grand_')).length;
  }

  int get completedGrandProjects {
    return _completedProjects.where((id) => id.startsWith('grand_')).length;
  }

  int get challenges5Min {
    return _completedChallenges.where((id) => id.contains('_5m')).length;
  }

  int get challenges10Min {
    return _completedChallenges.where((id) => id.contains('_10m')).length;
  }

  int get challenges30Min {
    return _completedChallenges.where((id) => id.contains('_30m')).length;
  }

  int getLevelCompletedCount(int level) {
    return _completedLessons.where((id) => id.startsWith('$level-')).length;
  }

  void loadProgress() {
    final lessons = StorageService.getProgress('completedLessons', defaultValue: []);
    _completedLessons.addAll(List<String>.from(lessons));

    final exercises = StorageService.getProgress('completedExercises', defaultValue: []);
    _completedExercises.addAll(List<String>.from(exercises));

    final projects = StorageService.getProgress('completedProjects', defaultValue: []);
    _completedProjects.addAll(List<String>.from(projects));

    final challenges = StorageService.getProgress('completedChallenges', defaultValue: []);
    _completedChallenges.addAll(List<String>.from(challenges));

    final badges = StorageService.getProgress('unlockedBadges', defaultValue: []);
    _unlockedBadges.addAll(List<String>.from(badges));

    _currentLessonId = StorageService.getProgress('currentLessonId', defaultValue: '');
    _currentLevel = StorageService.getProgress('currentLevel', defaultValue: 0);
    _bugsFound = StorageService.getProgress('bugsFound', defaultValue: 0);

    notifyListeners();
  }

  Future<void> completeLesson(String lessonId) async {
    _completedLessons.add(lessonId);
    _currentLessonId = lessonId;
    await StorageService.setProgress('completedLessons', _completedLessons.toList());
    await StorageService.setProgress('currentLessonId', lessonId);
    _checkBadges();
    notifyListeners();
  }

  Future<void> completeExercise(String exerciseId) async {
    _completedExercises.add(exerciseId);
    await StorageService.setProgress('completedExercises', _completedExercises.toList());
    _checkBadges();
    notifyListeners();
  }

  Future<void> completeProject(String projectId) async {
    _completedProjects.add(projectId);
    await StorageService.setProgress('completedProjects', _completedProjects.toList());
    _checkBadges();
    notifyListeners();
  }

  Future<void> completeChallenge(String challengeId) async {
    _completedChallenges.add(challengeId);
    await StorageService.setProgress('completedChallenges', _completedChallenges.toList());
    notifyListeners();
  }

  Future<void> setCurrentLevel(int level) async {
    _currentLevel = level;
    await StorageService.setProgress('currentLevel', level);
    notifyListeners();
  }

  Future<void> addBugFound() async {
    _bugsFound++;
    await StorageService.setProgress('bugsFound', _bugsFound);
    _checkBadges();
    notifyListeners();
  }

  Future<void> unlockBadge(String badgeId) async {
    _unlockedBadges.add(badgeId);
    await StorageService.setProgress('unlockedBadges', _unlockedBadges.toList());
    notifyListeners();
  }

  void _checkBadges() {
    if (_completedLessons.contains('hello_world') && !_unlockedBadges.contains('hello_world')) {
      unlockBadge('hello_world');
    }
    if (_completedLessons.contains('variables_intro') && !_unlockedBadges.contains('first_variable')) {
      unlockBadge('first_variable');
    }
    if (_completedLessons.contains('conditions_intro') && !_unlockedBadges.contains('conditions_master')) {
      unlockBadge('conditions_master');
    }
    if (_completedLessons.contains('loops_intro') && !_unlockedBadges.contains('loops_tamer')) {
      unlockBadge('loops_tamer');
    }
    if (_bugsFound >= 5 && !_unlockedBadges.contains('bug_hunter')) {
      unlockBadge('bug_hunter');
    }
    if (_completedProjects.isNotEmpty && !_unlockedBadges.contains('first_project')) {
      unlockBadge('first_project');
    }
    if (_completedProjects.length >= 10 && !_unlockedBadges.contains('ten_projects')) {
      unlockBadge('ten_projects');
    }
  }

  double get overallProgression {
    int totalItems = 60 + 40 + 22 + 30;
    int completed = _completedLessons.length + _completedExercises.length +
        _completedProjects.length + _completedChallenges.length;
    return (completed / totalItems * 100).clamp(0, 100);
  }

  bool isLessonCompleted(String lessonId) => _completedLessons.contains(lessonId);
  bool isExerciseCompleted(String exerciseId) => _completedExercises.contains(exerciseId);
  bool isProjectCompleted(String projectId) => _completedProjects.contains(projectId);

  Future<void> saveNote(String lessonId, String text) async {
    _notes.add(Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      lessonId: lessonId,
      text: text,
      date: DateTime.now(),
    ));
    await StorageService.setProgress('notes', _notes.map((n) => n.toMap()).toList());
    notifyListeners();
  }

  Future<void> updateNote(String noteId, String text) async {
    final index = _notes.indexWhere((n) => n.id == noteId);
    if (index != -1) {
      final old = _notes[index];
      _notes[index] = Note(
        id: old.id,
        lessonId: old.lessonId,
        text: text,
        date: old.date,
      );
      await StorageService.setProgress('notes', _notes.map((n) => n.toMap()).toList());
      notifyListeners();
    }
  }

  Future<void> deleteNote(String noteId) async {
    _notes.removeWhere((n) => n.id == noteId);
    await StorageService.setProgress('notes', _notes.map((n) => n.toMap()).toList());
    notifyListeners();
  }

  Future<void> resetProgress() async {
    _completedLessons.clear();
    _completedExercises.clear();
    _completedProjects.clear();
    _completedChallenges.clear();
    _unlockedBadges.clear();
    _currentLessonId = '';
    _currentLevel = 0;
    _bugsFound = 0;
    await StorageService.setProgress('completedLessons', []);
    await StorageService.setProgress('completedExercises', []);
    await StorageService.setProgress('completedProjects', []);
    await StorageService.setProgress('completedChallenges', []);
    await StorageService.setProgress('unlockedBadges', []);
    await StorageService.setProgress('currentLessonId', '');
    await StorageService.setProgress('currentLevel', 0);
    await StorageService.setProgress('bugsFound', 0);
    notifyListeners();
  }
}
