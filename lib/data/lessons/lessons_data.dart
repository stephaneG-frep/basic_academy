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

List<Lesson> get allLessons => getAllLessons();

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
  ];
}

List<Lesson> getAllLessons() {
  final List<Lesson> allLessons = [];

  allLessons.addAll(getIntroLessons());
  allLessons.addAll(getFundamentalsLessons());
  allLessons.addAll(getConditionsLessons());
  allLessons.addAll(getLoopsLessons());
  allLessons.addAll(getArraysLessons());
  allLessons.addAll(getFunctionsLessons());
  allLessons.addAll(getTextLessons());
  allLessons.addAll(getFilesLessons());
  allLessons.addAll(getStructuredLessons());
  allLessons.addAll(getAdvancedLessons());
  allLessons.addAll(getHistoryLessons());

  return allLessons;
}

List<Lesson> getLessonsByLevel(int level) {
  return getAllLessons().where((lesson) => lesson.level == level).toList();
}

List<Lesson> getLessonsByCategory(String category) {
  return getAllLessons().where((lesson) => lesson.category == category).toList();
}

List<String> getAllCategories() {
  return [
    'Découverte',
    'Fondamentaux',
    'Conditions',
    'Boucles',
    'Tableaux',
    'Fonctions',
    'Texte',
    'Fichiers',
    'Programmation structurée',
    'BASIC avancé',
    'Histoire de BASIC',
  ];
}

Map<int, String> getLevelNames() {
  return {
    0: 'Découverte',
    1: 'Fondamentaux',
    2: 'Conditions',
    3: 'Boucles',
    4: 'Tableaux',
    5: 'Fonctions',
    6: 'Texte',
    7: 'Fichiers',
    8: 'Programmation structurée',
    9: 'BASIC avancé',
    10: 'Histoire de BASIC',
  };
}
