import 'package:flutter/material.dart';

import 'screens/quiz_screen.dart';

void main() {
  runApp(const QuizGameApp());
}

/// Root application widget configured with a blue-and-white Material 3 theme.
class QuizGameApp extends StatelessWidget {
  const QuizGameApp({super.key});

  static const Color _primaryBlue = Color(0xFF1565C0);
  static const Color _lightBlueBackground = Color(0xFFF4F8FF);
  static const Color _primaryContainerBlue = Color(0xFFE3F2FD);
  static const Color _deepBlueText = Color(0xFF0D47A1);

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: _primaryBlue,
      brightness: Brightness.light,
    ).copyWith(
      primary: _primaryBlue,
      onPrimary: Colors.white,
      primaryContainer: _primaryContainerBlue,
      onPrimaryContainer: _deepBlueText,
      surface: Colors.white,
    );

    return MaterialApp(
      title: 'Flutter Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: _lightBlueBackground,
        appBarTheme: const AppBarTheme(
          backgroundColor: _primaryBlue,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
          shadowColor: _primaryBlue.withValues(alpha: 0.12),
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFD6E6FA)),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: _primaryBlue,
            foregroundColor: Colors.white,
            minimumSize: const Size(0, 50),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
      home: const QuizScreen(),
      builder: (BuildContext context, Widget? child) {
        final Widget appContent = child ?? const SizedBox.shrink();
        return LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            // Render natively full-screen on mobile viewports.
            if (constraints.maxWidth <= 480) {
              return appContent;
            }

            // On larger browser/desktop screens, preview inside a mobile-sized frame.
            return ColoredBox(
              color: const Color(0xFFE6EFFB),
              child: SafeArea(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 20,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 412,
                        maxHeight: 844,
                      ),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(32),
                          border: Border.all(
                            color: const Color(0xFF1E293B),
                            width: 6,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: _primaryBlue.withValues(alpha: 0.18),
                              blurRadius: 32,
                              offset: const Offset(0, 14),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(2),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: appContent,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
