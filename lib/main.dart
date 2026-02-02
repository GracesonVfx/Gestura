import 'package:flutter/material.dart';
import 'package:gestura/core/theme.dart';
import 'package:gestura/core/theme_notifier.dart';
import 'package:gestura/features/welcome/welcome_screen.dart';

// Global access to theme notifier (Service Locator pattern for simplicity)
final themeNotifier = ThemeNotifier();

void main() {
  runApp(const GesturaApp());
}

class GesturaApp extends StatelessWidget {
  const GesturaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeNotifier,
      builder: (context, child) {
        return MaterialApp(
          title: 'Gestura',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeNotifier.themeMode,
          home: const WelcomeScreen(),
        );
      },
    );
  }
}
