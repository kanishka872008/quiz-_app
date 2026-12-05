/// Represents a single multiple-choice quiz question.
class Question {
  const Question({
    required this.questionText,
    required this.options,
    required this.correctAnswer,
  });

  /// The prompt displayed to the user.
  final String questionText;

  /// The 4 answer choices for this question.
  final List<String> options;

  /// The exact text of the correct option in [options].
  final String correctAnswer;
}
