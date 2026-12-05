import 'package:flutter/material.dart';

import '../data/quiz_questions.dart';
import '../models/question.dart';
import '../widgets/option_button.dart';
import 'results_screen.dart';

/// Main quiz flow screen that manages question state and conditionally
/// switches to [ResultsScreen] once all questions are completed.
class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    this.questions = quizQuestions,
  });

  /// List of questions presented in this quiz session.
  final List<Question> questions;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const List<String> _optionLabels = ['A', 'B', 'C', 'D'];

  int currentIndex = 0;
  int score = 0;
  String? selectedAnswer;
  bool isQuizFinished = false;

  void _selectOption(String option) {
    // Lock selection once the user has picked an answer for this question.
    if (selectedAnswer != null) {
      return;
    }

    final Question currentQuestion = widget.questions[currentIndex];
    setState(() {
      selectedAnswer = option;
      if (option == currentQuestion.correctAnswer) {
        score++;
      }
    });
  }

  void _nextQuestion() {
    if (selectedAnswer == null) {
      return;
    }

    setState(() {
      if (currentIndex < widget.questions.length - 1) {
        currentIndex++;
        selectedAnswer = null;
      } else {
        isQuizFinished = true;
      }
    });
  }

  void _restartQuiz() {
    setState(() {
      currentIndex = 0;
      score = 0;
      selectedAnswer = null;
      isQuizFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isQuizFinished) {
      return ResultsScreen(
        score: score,
        totalQuestions: widget.questions.length,
        onRestart: _restartQuiz,
      );
    }

    final Question currentQuestion = widget.questions[currentIndex];
    final int totalQuestions = widget.questions.length;
    final bool isLastQuestion = currentIndex == totalQuestions - 1;
    final bool isAnswerLocked = selectedAnswer != null;
    final double progress = (currentIndex + 1) / totalQuestions;

    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Quiz'),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double horizontalPadding =
                constraints.maxWidth > 600 ? 32 : 20;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 16,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Progress header and linear progress bar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              'Question ${currentIndex + 1} of $totalQuestions',
                              style: textTheme.titleSmall?.copyWith(
                                color: colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Score: $score',
                              style: textTheme.labelLarge?.copyWith(
                                color: colorScheme.onPrimaryContainer,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          backgroundColor: const Color(0xFFDCEAFB),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            colorScheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Question Card
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'QUESTION ${currentIndex + 1}',
                                style: textTheme.labelMedium?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.0,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                currentQuestion.questionText,
                                style: textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF0F172A),
                                  height: 1.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // 4 Option Buttons
                      for (int i = 0; i < currentQuestion.options.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: OptionButton(
                            optionText: currentQuestion.options[i],
                            optionLabel: _optionLabels[i],
                            isSelected:
                                selectedAnswer == currentQuestion.options[i],
                            isCorrect: currentQuestion.options[i] ==
                                currentQuestion.correctAnswer,
                            isAnswerLocked: isAnswerLocked,
                            onTap: () =>
                                _selectOption(currentQuestion.options[i]),
                          ),
                        ),

                      const SizedBox(height: 6),

                      // Next / Finish Quiz button
                      FilledButton.icon(
                        onPressed: isAnswerLocked ? _nextQuestion : null,
                        icon: Icon(
                          isLastQuestion
                              ? Icons.check_rounded
                              : Icons.arrow_forward_rounded,
                        ),
                        label: Text(
                          isLastQuestion ? 'Finish Quiz' : 'Next',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
