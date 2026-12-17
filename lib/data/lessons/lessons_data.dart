import '../../models/lesson.dart';
import 'intro_lessons.dart';
import 'fundamentals_lessons.dart';
import 'conditions_lessons.dart';
import 'loops_lessons.dart';
import 'arrays_lessons.dart';
import 'functions_lessons.dart';
import 'text_lessons.dart';
import 'files_lessons.dart';
import 'structured_lessons.dart';
import 'advanced_lessons.dart';
import 'history_lessons.dart';
import 'games_lessons.dart';

class LessonLevel {
  final String name;
  final List<Lesson> lessons;
  const LessonLevel({required this.name, required this.lessons});
}

class LessonsData {
  static final List<LessonLevel> levels = [
    LessonLevel(name: 'Découverte', lessons: getIntroLessons()),
    LessonLevel(name: 'Fondamentaux', lessons: getFundamentalsLessons()),
    LessonLevel(name: 'Conditions', lessons: getConditionsLessons()),
    LessonLevel(name: 'Boucles', lessons: getLoopsLessons()),
    LessonLevel(name: 'Tableaux', lessons: getArraysLessons()),
    LessonLevel(name: 'Fonctions', lessons: getFunctionsLessons()),
    LessonLevel(name: 'Texte', lessons: getTextLessons()),
    LessonLevel(name: 'Fichiers', lessons: getFilesLessons()),
    LessonLevel(name: 'Programmation structurée', lessons: getStructuredLessons()),
    LessonLevel(name: 'BASIC avancé', lessons: getAdvancedLessons()),
    LessonLevel(name: 'Histoire de BASIC', lessons: getHistoryLessons()),
    // Toujours ajouter un niveau à la fin : les clés enregistrées dépendent
    // de la position (voir allKeys).
    LessonLevel(name: 'Graphisme et jeux', lessons: getGamesLessons()),
  ];

  static final List<Lesson> all = [for (final l in levels) ...l.lessons];

  static int get totalLessons => all.length;

  /// Clés de toutes les leçons, dans l'ordre du cours. Une clé a la forme
  /// `niveau-position` : c'est elle qui est enregistrée sur l'appareil.
  static final List<String> allKeys = [
    for (var l = 0; l < levels.length; l++)
      for (var i = 0; i < levels[l].lessons.length; i++) '$l-$i',
  ];

  static final Map<String, Lesson> _byKey = Map.fromIterables(allKeys, all);

  static Lesson? byKey(String key) => _byKey[key];

  /// Clé d'une leçon à partir de son identifiant (`fund_04` → `1-3`).
  static String? keyOf(String lessonId) {
    final index = all.indexWhere((l) => l.id == lessonId);
    return index == -1 ? null : allKeys[index];
  }
}
