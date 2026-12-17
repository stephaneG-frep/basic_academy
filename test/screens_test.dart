import 'package:basic_academy/app/app.dart';
import 'package:basic_academy/data/exercises/exercises_data.dart';
import 'package:basic_academy/data/lessons/lessons_data.dart';
import 'package:basic_academy/providers/favorites_provider.dart';
import 'package:basic_academy/providers/notes_provider.dart';
import 'package:basic_academy/providers/progress_provider.dart';
import 'package:basic_academy/providers/theme_provider.dart';
import 'package:basic_academy/screens/lessons/lesson_content_screen.dart';
import 'package:basic_academy/screens/lessons/lessons_screen.dart';
import 'package:basic_academy/screens/more/about_screen.dart';
import 'package:basic_academy/screens/more/documentation_screen.dart';
import 'package:basic_academy/screens/more/favorites_screen.dart';
import 'package:basic_academy/screens/more/glossary_screen.dart';
import 'package:basic_academy/screens/more/installation_screen.dart';
import 'package:basic_academy/screens/more/notes_screen.dart';
import 'package:basic_academy/screens/more/progression_screen.dart';
import 'package:basic_academy/screens/more/settings_screen.dart';
import 'package:basic_academy/screens/more/user_guide_screen.dart';
import 'package:basic_academy/screens/playground/playground_screen.dart';
import 'package:basic_academy/screens/practice/bug_hunter_screen.dart';
import 'package:basic_academy/screens/practice/challenge_screen.dart';
import 'package:basic_academy/screens/practice/exercise_screen.dart';
import 'package:basic_academy/screens/practice/practice_screen.dart';
import 'package:basic_academy/screens/projects/project_detail_screen.dart';
import 'package:basic_academy/screens/projects/projects_screen.dart';
import 'package:basic_academy/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Lance l'application sur un écran de 360 × 780 ; si [screen] est donné, il
/// est ouvert par-dessus l'accueil.
Future<void> pumpApp(
  WidgetTester tester, {
  Widget? screen,
  Map<String, Object> storage = const {},
}) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues(storage);
  await StorageService.init();
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(
            create: (_) => ProgressProvider()..loadProgress()),
        ChangeNotifierProvider(
            create: (_) => FavoritesProvider()..loadFavorites()),
        ChangeNotifierProvider(create: (_) => NotesProvider()..loadNotes()),
      ],
      child: const BasicAcademyApp(),
    ),
  );
  if (screen != null) {
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .push(MaterialPageRoute<void>(builder: (_) => screen));
  }
  await tester.pumpAndSettle();
}

Future<void> tapText(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  const homeLinks = {
    'Continuer': LessonContentScreen,
    'Playground': PlaygroundScreen,
    'Documentation': DocumentationScreen,
    'Mini-projets': ProjectsScreen,
  };
  homeLinks.forEach((label, screen) {
    testWidgets('accueil : « $label » ouvre le bon écran', (tester) async {
      await pumpApp(tester);
      await tapText(tester, find.text(label));
      expect(find.byType(screen), findsOneWidget);
    });
  });

  testWidgets('accueil : Cours et Exercices changent d\'onglet',
      (tester) async {
    await pumpApp(tester);
    await tapText(tester, find.widgetWithIcon(InkWell, Icons.quiz).first);
    expect(find.byType(PracticeScreen), findsOneWidget);
    await tapText(tester, find.text('Accueil'));
    await tapText(tester, find.widgetWithIcon(InkWell, Icons.school).first);
    expect(find.byType(LessonsScreen), findsOneWidget);
  });

  testWidgets('on peut faire tous les exercices jusqu\'au dernier',
      (tester) async {
    await pumpApp(tester, screen: const ExerciseScreen());
    final exercises = ExercisesData.all;
    for (final exercise in exercises) {
      await tapText(
          tester, find.byType(RadioListTile<int>).at(exercise.correctIndex));
      expect(find.text('Correct !'), findsOneWidget, reason: exercise.id);
      await tapText(tester, find.byType(FilledButton));
    }
    expect(find.byType(ExerciseScreen), findsNothing);
    final saved = StorageService.getProgress('completedExercises') as List;
    expect(saved.length, exercises.length);
  });

  testWidgets('la recherche trouve chaque type de contenu et l\'ouvre',
      (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byTooltip('Rechercher'));
    await tester.pumpAndSettle();
    for (final query in ['print', 'tableau', 'variable', 'jeu', 'zzzz']) {
      await tester.enterText(find.byType(TextField), query);
      await tester.pumpAndSettle();
    }
    expect(find.textContaining('Aucun résultat'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'GOSUB');
    await tester.pumpAndSettle();
    await tapText(tester, find.widgetWithText(ListTile, 'GOSUB').first);
    expect(find.byType(DocumentationScreen), findsOneWidget);
  });

  testWidgets('une note écrite dans une leçon apparaît dans Notes',
      (tester) async {
    final lesson = LessonsData.byKey('1-0')!;
    await pumpApp(tester,
        screen: LessonContentScreen(lessonId: '1-0', lesson: lesson));
    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(find.byIcon(Icons.note_add_outlined));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'À revoir');
    await tester.tap(find.text('Sauvegarder'));
    await tester.pumpAndSettle();

    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator
        .push(MaterialPageRoute<void>(builder: (_) => const NotesScreen()));
    await tester.pumpAndSettle();
    expect(find.text('À revoir'), findsOneWidget);
    expect(find.text(lesson.title), findsOneWidget);
    navigator
        .push(MaterialPageRoute<void>(builder: (_) => const FavoritesScreen()));
    await tester.pumpAndSettle();
    expect(find.text(lesson.title), findsOneWidget);
  });

  testWidgets('Playground : long programme, sauvegarde et réouverture',
      (tester) async {
    await pumpApp(tester, screen: const PlaygroundScreen());
    final code = List.generate(
        80, (i) => '${(i + 1) * 10} PRINT "Une ligne assez longue $i"');
    await tester.enterText(find.byType(TextField), code.join('\n'));
    await tester.tap(find.text('Sauvegarder'));
    await tester.pumpAndSettle();
    await tester.enterText(
        find.widgetWithText(TextField, 'Nom du programme'), 'Essai');
    await tester.tap(find.widgetWithText(FilledButton, 'Sauvegarder'));
    await tester.pumpAndSettle();
    expect(StorageService.getPrograms()['Essai'], code.join('\n'));

    await tester.tap(find.byTooltip('Tout effacer'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Mes programmes'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Essai'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Une ligne assez longue 79'), findsOneWidget);
  });

  testWidgets('un bug trouvé et un challenge réussi sont enregistrés',
      (tester) async {
    await pumpApp(tester, screen: const BugHunterScreen());
    await tapText(tester, find.textContaining('POINT-VIRGULE'));
    expect(StorageService.getProgress('foundBugs'), ['bh_01']);

    await pumpApp(tester, screen: const ChallengeScreen(durationMinutes: 5));
    await tapText(tester, find.byType(ListTile).first);
    await tapText(tester, find.text('Marquer comme réussi'));
    expect(StorageService.getProgress('completedChallenges'), ['ch_01']);
  });

  final screens = <Widget>[
    const PlaygroundScreen(),
    const DocumentationScreen(),
    const GlossaryScreen(),
    const InstallationScreen(),
    const ProgressionScreen(),
    const SettingsScreen(),
    const UserGuideScreen(),
    const AboutScreen(),
    const ChallengeScreen(durationMinutes: 30),
    const ProjectDetailScreen(projectId: 'gp_04'),
  ];
  const themes = <String, Map<String, Object>>{
    'clair': {'themeIndex': 1},
    'sombre': {'themeIndex': 2},
    'rétro': {'isRetro': true},
  };
  themes.forEach((name, storage) {
    testWidgets('tous les écrans s\'affichent sans erreur ($name)',
        (tester) async {
      for (final screen in screens) {
        await pumpApp(tester, screen: screen, storage: storage);
        expect(tester.takeException(), isNull, reason: '$screen');
      }
      for (final key in LessonsData.allKeys) {
        await pumpApp(
          tester,
          screen: LessonContentScreen(
              lessonId: key, lesson: LessonsData.byKey(key)!),
          storage: storage,
        );
        expect(tester.takeException(), isNull, reason: 'leçon $key');
      }
    });
  });
}
