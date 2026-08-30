import 'package:flutter_test/flutter_test.dart';
import 'package:basic_academy/models/lesson.dart';
import 'package:basic_academy/models/exercise.dart';
import 'package:basic_academy/models/project.dart';
import 'package:basic_academy/models/doc_command.dart';
import 'package:basic_academy/models/glossary_term.dart';

void main() {
  group('Lesson Model', () {
    test('creates lesson with sections', () {
      final lesson = Lesson(
        id: 'test_lesson',
        title: 'Test',
        subtitle: 'Subtitle',
        level: 0,
        order: 0,
        category: 'Test',
        sections: [
          LessonSection(
            title: 'Section 1',
            content: 'Content 1',
          ),
        ],
      );
      expect(lesson.id, 'test_lesson');
      expect(lesson.sections.length, 1);
      expect(lesson.sections[0].title, 'Section 1');
    });
  });

  group('Exercise Model', () {
    test('creates exercise with options', () {
      final exercise = Exercise(
        id: 'ex_1',
        title: 'QCM Test',
        type: 'qcm',
        difficulty: 'Facile',
        level: 1,
        question: 'Question?',
        options: ['A', 'B', 'C', 'D'],
        correctIndex: 0,
        explanation: 'Because A',
      );
      expect(exercise.options.length, 4);
      expect(exercise.correctIndex, 0);
    });
  });

  group('Project Model', () {
    test('creates project with all fields', () {
      final project = Project(
        id: 'proj_1',
        title: 'Test Project',
        description: 'A test project',
        difficulty: 'Facile',
        difficultyLevel: 1,
        requiredSkills: ['PRINT'],
        objective: 'Learn PRINT',
        specifications: ['Specs here'],
        steps: ['Step 1', 'Step 2'],
        solution: 'PRINT "Hello"',
        explanation: 'This prints hello',
        improvements: ['Add input'],
      );
      expect(project.steps.length, 2);
      expect(project.isGrandProject, false);
    });
  });

  group('DocCommand Model', () {
    test('creates command doc', () {
      final cmd = DocCommand(
        name: 'PRINT',
        definition: 'Affiche du texte',
        syntax: 'PRINT expression',
        example: 'PRINT "Bonjour"',
        result: 'Bonjour',
        remarks: 'Standard BASIC',
        commonErrors: 'Oublier les guillemets',
        compatibility: 'Tous dialectes',
      );
      expect(cmd.name, 'PRINT');
    });
  });

  group('GlossaryTerm Model', () {
    test('creates term', () {
      final term = GlossaryTerm(
        term: 'Variable',
        definition: 'Espace de stockage',
        example: 'DIM x AS INTEGER',
      );
      expect(term.term, 'Variable');
      expect(term.example, isNotNull);
    });
  });
}
