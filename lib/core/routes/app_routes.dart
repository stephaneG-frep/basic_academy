import 'package:flutter/material.dart';

import '../../screens/home/home_screen.dart';
import '../../screens/lessons/lessons_screen.dart';
import '../../screens/practice/practice_screen.dart';
import '../../screens/projects/projects_screen.dart';
import '../../screens/more/more_screen.dart';
import '../../screens/lessons/lesson_detail_screen.dart';
import '../../screens/lessons/lesson_content_screen.dart';
import '../../screens/playground/playground_screen.dart';
import '../../screens/search/search_screen.dart';
import '../../screens/more/glossary_screen.dart';
import '../../screens/more/documentation_screen.dart';
import '../../screens/more/installation_screen.dart';
import '../../screens/more/favorites_screen.dart';
import '../../screens/more/notes_screen.dart';
import '../../screens/more/progression_screen.dart';
import '../../screens/more/settings_screen.dart';
import '../../screens/more/about_screen.dart';
import '../../screens/more/user_guide_screen.dart';
import '../../screens/practice/exercise_screen.dart';
import '../../screens/practice/bug_hunter_screen.dart';
import '../../screens/practice/challenge_screen.dart';
import '../../screens/projects/project_detail_screen.dart';
import '../../models/lesson.dart';

class AppRoutes {
  static const String home = '/';
  static const String lessons = '/lessons';
  static const String practice = '/practice';
  static const String projects = '/projects';
  static const String more = '/more';
  static const String lessonDetail = '/lesson-detail';
  static const String lessonContent = '/lesson-content';
  static const String playground = '/playground';
  static const String search = '/search';
  static const String glossary = '/glossary';
  static const String documentation = '/documentation';
  static const String installation = '/installation';
  static const String favorites = '/favorites';
  static const String notes = '/notes';
  static const String progression = '/progression';
  static const String settings = '/settings';
  static const String about = '/about';
  static const String userGuide = '/user-guide';
  static const String exercise = '/exercise';
  static const String bugHunter = '/bug-hunter';
  static const String challenge = '/challenge';
  static const String projectDetail = '/project-detail';

  static Map<String, WidgetBuilder> get routes => {
        home: (_) => const HomeScreen(),
        lessons: (_) => const LessonsScreen(),
        practice: (_) => const PracticeScreen(),
        projects: (_) => const ProjectsScreen(),
        more: (_) => const MoreScreen(),
        playground: (_) => const PlaygroundScreen(),
        search: (_) => const SearchScreen(),
        glossary: (_) => const GlossaryScreen(),
        documentation: (_) => const DocumentationScreen(),
        installation: (_) => const InstallationScreen(),
        favorites: (_) => const FavoritesScreen(),
        notes: (_) => const NotesScreen(),
        progression: (_) => const ProgressionScreen(),
        settings: (_) => const SettingsScreen(),
        about: (_) => const AboutScreen(),
        userGuide: (_) => const UserGuideScreen(),
        bugHunter: (_) => const BugHunterScreen(),
      };

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case lessonDetail:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => LessonDetailScreen(
            levelIndex: args?['levelIndex'] ?? 0,
            levelName: args?['levelName'] ?? '',
          ),
        );
      case lessonContent:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => LessonContentScreen(
            lessonId: args?['lessonId'] ?? '',
            lesson: args?['lesson'] as Lesson,
          ),
        );
      case exercise:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => ExerciseScreen(
            category: args?['category'] ?? '',
          ),
        );
      case challenge:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => ChallengeScreen(
            durationMinutes: args?['duration'] ?? 5,
          ),
        );
      case projectDetail:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => ProjectDetailScreen(
            projectId: args?['projectId'] ?? '',
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('Route inconnue: ${settings.name}')),
          ),
        );
    }
  }
}
