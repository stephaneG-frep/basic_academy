class AppConstants {
  static const String appName = 'BASIC Academy';
  static const String appTagline = 'Apprendre BASIC de zéro à expert';
  static const String appVersion = '1.0.0';

  static const int totalLevels = 10;
  static const List<AppBadge> badges = [
    AppBadge('hello_world', '🌍', 'Hello World', 'Terminer la leçon « Mon premier programme »'),
    AppBadge('first_variable', '📦', 'Première variable', 'Terminer la leçon « Les variables »'),
    AppBadge('conditions_master', '👑', 'Maître des conditions', 'Terminer le niveau 2'),
    AppBadge('loops_tamer', '🐉', 'Dompteur de boucles', 'Terminer le niveau 3'),
    AppBadge('bug_hunter', '🐛', 'Bug Hunter', 'Trouver 5 bugs dans le code'),
    AppBadge('first_project', '🏆', 'Premier projet', 'Terminer un projet'),
    AppBadge('ten_projects', '🏅', '10 projets', 'Terminer 10 mini-projets'),
    AppBadge('explorer', '🧭', 'BASIC Explorer', 'Terminer une leçon dans chaque niveau'),
    AppBadge('master', '🎓', 'BASIC Master', 'Terminer toutes les leçons'),
  ];
}

class AppBadge {
  final String id;
  final String icon;
  final String name;
  final String description;

  const AppBadge(this.id, this.icon, this.name, this.description);
}
