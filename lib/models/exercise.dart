class Exercise {
  final String id;
  final String title;
  final String type;
  final String difficulty;
  final int level;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String? codeSnippet;
  final String? hint;
  final String? correction;

  Exercise({
    required this.id,
    required this.title,
    required this.type,
    required this.difficulty,
    required this.level,
    required this.question,
    this.options = const [],
    required this.correctIndex,
    required this.explanation,
    this.codeSnippet,
    this.hint,
    this.correction,
  });
}
