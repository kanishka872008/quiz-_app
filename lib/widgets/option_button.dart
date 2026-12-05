import 'package:flutter/material.dart';

/// A rounded, accessible multiple-choice option button that shows
/// blue/white styling before selection and green/red feedback after selection.
class OptionButton extends StatelessWidget {
  const OptionButton({
    super.key,
    required this.optionText,
    required this.optionLabel,
    required this.isSelected,
    required this.isCorrect,
    required this.isAnswerLocked,
    required this.onTap,
  });

  /// The answer text shown on the button.
  final String optionText;

  /// Short prefix label such as "A", "B", "C", or "D".
  final String optionLabel;

  /// Whether this option was the one chosen by the user.
  final bool isSelected;

  /// Whether this option matches the question's correct answer.
  final bool isCorrect;

  /// Whether an answer has already been selected for the current question.
  final bool isAnswerLocked;

  /// Callback invoked when the user taps this option (ignored when locked).
  final VoidCallback onTap;

  static const Color _primaryBlue = Color(0xFF1565C0);
  static const Color _softBlue = Color(0xFFEAF2FD);
  static const Color _blueBorder = Color(0xFFC5DAF7);

  static const Color _correctBg = Color(0xFFE8F5E9);
  static const Color _correctBorder = Color(0xFF2E7D32);
  static const Color _correctText = Color(0xFF1B5E20);

  static const Color _wrongBg = Color(0xFFFFEBEE);
  static const Color _wrongBorder = Color(0xFFC62828);
  static const Color _wrongText = Color(0xFFB71C1C);

  @override
  Widget build(BuildContext context) {
    final bool showAsCorrect = isAnswerLocked && isCorrect;
    final bool showAsWrong = isAnswerLocked && isSelected && !isCorrect;

    final Color backgroundColor;
    final Color borderColor;
    final Color textColor;
    final Color badgeBgColor;
    final Color badgeTextColor;
    IconData? statusIcon;

    if (showAsCorrect) {
      backgroundColor = _correctBg;
      borderColor = _correctBorder;
      textColor = _correctText;
      badgeBgColor = _correctBorder;
      badgeTextColor = Colors.white;
      statusIcon = Icons.check_circle_rounded;
    } else if (showAsWrong) {
      backgroundColor = _wrongBg;
      borderColor = _wrongBorder;
      textColor = _wrongText;
      badgeBgColor = _wrongBorder;
      badgeTextColor = Colors.white;
      statusIcon = Icons.cancel_rounded;
    } else if (isAnswerLocked) {
      backgroundColor = Colors.white;
      borderColor = const Color(0xFFE2E8F0);
      textColor = const Color(0xFF64748B);
      badgeBgColor = const Color(0xFFF1F5F9);
      badgeTextColor = const Color(0xFF64748B);
    } else {
      backgroundColor = Colors.white;
      borderColor = _blueBorder;
      textColor = const Color(0xFF0F172A);
      badgeBgColor = _softBlue;
      badgeTextColor = _primaryBlue;
    }

    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: isAnswerLocked ? null : onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: backgroundColor,
          disabledBackgroundColor: backgroundColor,
          foregroundColor: textColor,
          disabledForegroundColor: textColor,
          elevation: isAnswerLocked ? 0 : 1,
          shadowColor: _primaryBlue.withValues(alpha: 0.08),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          alignment: Alignment.centerLeft,
          side: BorderSide(
            color: borderColor,
            width: (showAsCorrect || showAsWrong) ? 2.0 : 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: badgeBgColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                optionLabel,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: badgeTextColor,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                optionText,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: (showAsCorrect || showAsWrong)
                          ? FontWeight.w600
                          : FontWeight.w500,
                      color: textColor,
                    ),
              ),
            ),
            if (statusIcon != null) ...[
              const SizedBox(width: 10),
              Icon(
                statusIcon,
                color: showAsCorrect ? _correctBorder : _wrongBorder,
                size: 22,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
