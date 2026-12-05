import 'package:flutter/material.dart';

/// Displays the final quiz summary with score breakdown and restart action.
class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.onRestart,
  });

  /// Number of questions answered correctly.
  final int score;

  /// Total number of questions in the quiz.
  final int totalQuestions;

  /// Callback invoked when the user taps "Restart Quiz".
  final VoidCallback onRestart;

  int get _wrongAnswers => totalQuestions - score;

  int get _percentage =>
      totalQuestions == 0 ? 0 : ((score / totalQuestions) * 100).round();

  String get _resultHeadline {
    if (_percentage >= 90) {
      return 'Outstanding!';
    }
    if (_percentage >= 70) {
      return 'Great Job!';
    }
    if (_percentage >= 50) {
      return 'Good Effort!';
    }
    return 'Keep Practicing!';
  }

  String get _resultMessage {
    if (_percentage >= 90) {
      return 'You mastered this quiz with an impressive score.';
    }
    if (_percentage >= 70) {
      return 'Strong performance! You know your trivia well.';
    }
    if (_percentage >= 50) {
      return 'Nice work! Play again to push your score even higher.';
    }
    return 'Every attempt builds knowledge. Give it another try!';
  }

  IconData get _resultIcon {
    if (_percentage >= 70) {
      return Icons.emoji_events_rounded;
    }
    if (_percentage >= 50) {
      return Icons.thumb_up_alt_rounded;
    }
    return Icons.school_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Results'),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double horizontalPadding =
                constraints.maxWidth > 600 ? 32 : 20;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 24,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  color: colorScheme.primaryContainer,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  _resultIcon,
                                  size: 42,
                                  color: colorScheme.primary,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                _resultHeadline,
                                textAlign: TextAlign.center,
                                style: textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: colorScheme.primary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _resultMessage,
                                textAlign: TextAlign.center,
                                style: textTheme.bodyLarge?.copyWith(
                                  color: const Color(0xFF475569),
                                ),
                              ),
                              const SizedBox(height: 24),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 20,
                                  horizontal: 16,
                                ),
                                decoration: BoxDecoration(
                                  color: colorScheme.primary,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      'Final Score',
                                      style: textTheme.labelLarge?.copyWith(
                                        color: Colors.white.withValues(alpha: 0.9),
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      '$score / $totalQuestions',
                                      style: textTheme.displaySmall?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '$_percentage% Accuracy',
                                      style: textTheme.titleSmall?.copyWith(
                                        color: const Color(0xFFDBEAFE),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: _StatTile(
                                      label: 'Correct',
                                      value: '$score',
                                      icon: Icons.check_circle_rounded,
                                      accentColor: const Color(0xFF2E7D32),
                                      backgroundColor: const Color(0xFFE8F5E9),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _StatTile(
                                      label: 'Wrong',
                                      value: '$_wrongAnswers',
                                      icon: Icons.cancel_rounded,
                                      accentColor: const Color(0xFFC62828),
                                      backgroundColor: const Color(0xFFFFEBEE),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      FilledButton.icon(
                        onPressed: onRestart,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Restart Quiz'),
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

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.accentColor,
    required this.backgroundColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color accentColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: accentColor, size: 24),
          const SizedBox(height: 6),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: accentColor,
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: accentColor,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
