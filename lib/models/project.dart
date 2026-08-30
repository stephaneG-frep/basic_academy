class Project {
  final String id;
  final String title;
  final String description;
  final String difficulty;
  final int difficultyLevel;
  final List<String> requiredSkills;
  final String objective;
  final List<String> specifications;
  final List<String> steps;
  final String? hint;
  final String solution;
  final String explanation;
  final List<String> improvements;
  final bool isGrandProject;
  final int order;

  Project({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.difficultyLevel,
    required this.requiredSkills,
    required this.objective,
    required this.specifications,
    required this.steps,
    this.hint,
    required this.solution,
    required this.explanation,
    required this.improvements,
    this.isGrandProject = false,
    this.order = 0,
  });
}
