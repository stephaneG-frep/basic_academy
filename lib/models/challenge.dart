class Challenge {
  final String id;
  final String title;
  final int durationMinutes;
  final String difficulty;
  final String description;
  final String startingCode;
  final String solution;
  final List<String> hints;
  final List<String> requirements;

  Challenge({
    required this.id,
    required this.title,
    required this.durationMinutes,
    required this.difficulty,
    required this.description,
    required this.startingCode,
    required this.solution,
    required this.hints,
    required this.requirements,
  });
}
