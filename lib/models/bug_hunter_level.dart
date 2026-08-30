class BugHunterLevel {
  final String id;
  final String difficulty;
  final String title;
  final String buggyCode;
  final String bugDescription;
  final String explanation;
  final String fixedCode;
  final List<String> choices;
  final int correctIndex;

  BugHunterLevel({
    required this.id,
    required this.difficulty,
    required this.title,
    required this.buggyCode,
    required this.bugDescription,
    required this.explanation,
    required this.fixedCode,
    required this.choices,
    required this.correctIndex,
  });
}
