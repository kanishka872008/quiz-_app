import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_game/data/quiz_questions.dart';
import 'package:quiz_game/main.dart';
import 'package:quiz_game/models/question.dart';
import 'package:quiz_game/screens/quiz_screen.dart';
import 'package:quiz_game/widgets/option_button.dart';

void main() {
  test('quizQuestions contains at least 10 valid 4-option questions', () {
    expect(quizQuestions.length, greaterThanOrEqualTo(10));
    for (final Question q in quizQuestions) {
      expect(q.questionText.trim(), isNotEmpty);
      expect(q.options.length, equals(4));
      expect(q.options, contains(q.correctAnswer));
    }
  });

  testWidgets(
    'Quiz flow locks selection, highlights green/red, advances, shows results, and restarts',
    (WidgetTester tester) async {
      await tester.pumpWidget(const QuizGameApp());

      // Question 1 initial state
      expect(find.text('Question 1 of 10'), findsOneWidget);
      expect(find.text('Score: 0'), findsOneWidget);
      expect(find.text('Next'), findsOneWidget);
      expect(find.byType(OptionButton), findsNWidgets(4));

      // Next button should be disabled before picking an answer.
      await tester.ensureVisible(find.text('Next'));
      await tester.tap(find.text('Next'));
      await tester.pump();
      expect(find.text('Question 1 of 10'), findsOneWidget);

      // Tap the correct answer for Question 1 ("Mars")
      await tester.ensureVisible(find.text('Mars'));
      await tester.tap(find.text('Mars'));
      await tester.pump();

      expect(find.text('Score: 1'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);

      // Tapping another option on Question 1 must be locked (score stays 1).
      await tester.ensureVisible(find.text('Venus'));
      await tester.tap(find.text('Venus'));
      await tester.pump();
      expect(find.text('Score: 1'), findsOneWidget);
      expect(find.byIcon(Icons.cancel_rounded), findsNothing);

      // Advance to Question 2
      await tester.ensureVisible(find.text('Next'));
      await tester.tap(find.text('Next'));
      await tester.pump();
      expect(find.text('Question 2 of 10'), findsOneWidget);

      // Tap a wrong answer on Question 2 ("Kotlin" instead of "Dart")
      await tester.ensureVisible(find.text('Kotlin'));
      await tester.tap(find.text('Kotlin'));
      await tester.pump();

      // Score should remain 1; chosen wrong option gets red cancel icon and
      // correct option gets green check icon.
      expect(find.text('Score: 1'), findsOneWidget);
      expect(find.byIcon(Icons.cancel_rounded), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);

      // Complete remaining questions (3 through 10)
      for (int i = 2; i < quizQuestions.length; i++) {
        await tester.ensureVisible(find.text('Next'));
        await tester.tap(find.text('Next'));
        await tester.pump();

        expect(find.text('Question ${i + 1} of 10'), findsOneWidget);
        if (i == quizQuestions.length - 1) {
          expect(find.text('Finish Quiz'), findsOneWidget);
        }

        // Answer correctly
        await tester.ensureVisible(find.text(quizQuestions[i].correctAnswer));
        await tester.tap(find.text(quizQuestions[i].correctAnswer));
        await tester.pump();
      }

      // Finish quiz and verify Results Screen
      await tester.ensureVisible(find.text('Finish Quiz'));
      await tester.tap(find.text('Finish Quiz'));
      await tester.pump();

      expect(find.text('Quiz Results'), findsOneWidget);
      expect(find.text('9 / 10'), findsOneWidget);
      expect(find.text('90% Accuracy'), findsOneWidget);
      expect(find.text('Outstanding!'), findsOneWidget);
      expect(find.text('9'), findsOneWidget); // Correct count
      expect(find.text('1'), findsOneWidget); // Wrong count
      expect(find.text('Restart Quiz'), findsOneWidget);

      // Restart quiz and verify full reset
      await tester.ensureVisible(find.text('Restart Quiz'));
      await tester.tap(find.text('Restart Quiz'));
      await tester.pump();

      expect(find.text('Question 1 of 10'), findsOneWidget);
      expect(find.text('Score: 0'), findsOneWidget);
      expect(find.byType(QuizScreen), findsOneWidget);
    },
  );

  testWidgets('Responsive layout renders without overflow on narrow and wide viewports',
      (WidgetTester tester) async {
    // Narrow mobile screen (320x568)
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const QuizGameApp());
    expect(tester.takeException(), isNull);

    // Wide desktop/tablet screen (1200x800)
    tester.view.physicalSize = const Size(1200, 800);
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
