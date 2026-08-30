class Lesson {
  final String id;
  final String title;
  final String subtitle;
  final int level;
  final int order;
  final String category;
  final List<LessonSection> sections;
  final List<String> tags;

  Lesson({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.level,
    required this.order,
    required this.category,
    required this.sections,
    this.tags = const [],
  });
}

class LessonSection {
  final String title;
  final String content;
  final String? codeExample;
  final String? codeExplanation;
  final String? commonMistakes;
  final String? exercise;

  LessonSection({
    required this.title,
    required this.content,
    this.codeExample,
    this.codeExplanation,
    this.commonMistakes,
    this.exercise,
  });
}
