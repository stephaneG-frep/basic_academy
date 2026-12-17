import 'package:basic_academy/core/utils/lesson_content_parser.dart';
import 'package:basic_academy/data/documentation/documentation_data.dart';
import 'package:basic_academy/data/exercises/exercises_data.dart';
import 'package:basic_academy/data/glossary/glossary_data.dart';
import 'package:basic_academy/data/lessons/lessons_data.dart';
import 'package:basic_academy/data/projects/projects_data.dart';
import 'package:flutter_test/flutter_test.dart';

void expectUnique(Iterable<String> ids) =>
    expect(ids.toSet().length, ids.length, reason: 'identifiants en double');

/// Vérifie les numéros de ligne, les guillemets, les sauts et les noms
/// réservés d'un programme BASIC numéroté.
void expectValidProgram(String id, String code) {
  final lines = code.split('\n');
  if (!RegExp(r'^\d').hasMatch(code)) {
    expectValidStructuredProgram(id, lines);
    return;
  }
  final numbers = <int>[];
  for (final line in lines) {
    final match = RegExp(r'^(\d+) \S').firstMatch(line);
    expect(match, isNotNull, reason: '$id : ligne sans numéro « $line »');
    final number = int.parse(match!.group(1)!);
    if (numbers.isNotEmpty) {
      expect(number, greaterThan(numbers.last),
          reason: '$id : ligne $number en double ou mal placée');
    }
    numbers.add(number);
    expect('"'.allMatches(line).length.isEven, isTrue,
        reason: '$id : guillemet manquant ligne $number');
  }
  for (final line in lines) {
    final bare = line.replaceAll(RegExp(r'"[^"]*"'), '""');
    for (final jump
        in RegExp(r'\b(?:GOTO|GOSUB) (\d+(?:, *\d+)*)').allMatches(bare)) {
      for (final target in jump.group(1)!.split(',')) {
        expect(numbers, contains(int.parse(target.trim())),
            reason: '$id : saut vers une ligne absente « $line »');
      }
    }
    expect(
      RegExp(r'\b(POS|DEF|EXP|LOC|NAME|TYPE|KEY|TAB|DATA) =').hasMatch(bare),
      isFalse,
      reason: '$id : mot réservé utilisé comme variable « $line »',
    );
  }
}

/// Vérifie un programme sans numéros de ligne : guillemets, blocs fermés dans
/// l'ordre, et SUB/FUNCTION déclarés, définis et appelés.
void expectValidStructuredProgram(String id, List<String> lines) {
  final open = <String>[];
  final declared = <String>{};
  final defined = <String>{};
  void close(String block, String line) {
    expect(open, isNotEmpty, reason: '$id : bloc non ouvert « $line »');
    expect(open.removeLast(), block, reason: '$id : « $line »');
  }

  for (final raw in lines) {
    final line = raw.trim();
    if (line.startsWith("'")) continue;
    expect('"'.allMatches(line).length.isEven, isTrue,
        reason: '$id : guillemet manquant « $line »');
    final words = line.split(RegExp(r'[ (]+'));
    switch (words.first) {
      case 'DECLARE':
        declared.add(words[2]);
      case 'SUB' || 'FUNCTION':
        expect(open, isEmpty, reason: '$id : « $line » dans un bloc');
        defined.add(words[1]);
        open.add(words.first);
      case 'DO' || 'FOR' || 'SELECT':
        open.add(words.first);
      case 'IF' when line.endsWith('THEN'):
        open.add('IF');
      case 'LOOP':
        close('DO', line);
      case 'NEXT':
        close('FOR', line);
      case 'END' when words.length > 1:
        close(words[1], line);
      case 'CALL':
        expect(declared, contains(words[1]), reason: '$id : « $line »');
    }
  }
  expect(open, isEmpty, reason: '$id : blocs non fermés');
  expect(defined, declared, reason: '$id : DECLARE et définitions');
}

void main() {
  test('les identifiants sont uniques', () {
    expectUnique(LessonsData.all.map((l) => l.id));
    expectUnique(ExercisesData.all.map((e) => e.id));
    expectUnique(getAllProjects().map((p) => p.id));
    expectUnique(getAllChallenges().map((c) => c.id));
    expectUnique(getBugHunterLevels().map((b) => b.id));
    expectUnique(DocumentationData.commands.map((c) => c.name));
    expectUnique(GlossaryData.terms.map((t) => t.term));
  });

  test('chaque question a des réponses et une bonne réponse valide', () {
    for (final e in ExercisesData.all) {
      expect(e.options.length, greaterThan(1), reason: e.id);
      expect(e.correctIndex, inInclusiveRange(0, e.options.length - 1),
          reason: e.id);
      expectUnique(e.options);
    }
    for (final b in getBugHunterLevels()) {
      expect(b.choices.length, greaterThan(1), reason: b.id);
      expect(b.correctIndex, inInclusiveRange(0, b.choices.length - 1),
          reason: b.id);
    }
  });

  test('les solutions BASIC sont bien formées', () {
    for (final p in getAllProjects()) {
      expectValidProgram(p.id, p.solution);
    }
    for (final c in getAllChallenges()) {
      expectValidProgram(c.id, c.solution);
    }
    for (final b in getBugHunterLevels()) {
      expectValidProgram(b.id, b.fixedCode);
    }
  });

  test('le code des leçons a des guillemets équilibrés', () {
    var codeBlocks = 0;
    for (final lesson in LessonsData.all) {
      for (final section in lesson.sections) {
        for (final block in parseLessonContent(section.content)) {
          if (!block.isCode) continue;
          codeBlocks++;
          for (final line in block.text.split('\n')) {
            final code =
                line.replaceAll(RegExp(r'"[^"]*"'), '').split("'").first;
            expect(code.contains('"'), isFalse, reason: '${lesson.id} : $line');
          }
        }
      }
    }
    expect(codeBlocks, greaterThan(150));
  });

  test('parseLessonContent sépare texte et code sans rien perdre', () {
    final blocks = parseLessonContent(
      'PRINT affiche du texte :\nPRINT "A"\n\nx = 1\n\nVoilà le résultat.',
    );
    expect(blocks.map((b) => b.isCode), [false, true, false]);
    expect(blocks[1].text, 'PRINT "A"\n\nx = 1');

    String letters(String s) => s.replaceAll(RegExp(r'\s'), '');
    for (final lesson in LessonsData.all) {
      for (final s in lesson.sections) {
        expect(
          letters(parseLessonContent(s.content).map((b) => b.text).join()),
          letters(s.content),
        );
      }
    }
  });

  test('les commandes de base sont documentées', () {
    final names = DocumentationData.commands.map((c) => c.name);
    expect(
      names,
      containsAll([
        'GOTO', 'GOSUB', 'OPEN', 'CLOSE', 'CLS', r'LEFT$', 'MOD', 'AND', //
      ]),
    );
  });
}
