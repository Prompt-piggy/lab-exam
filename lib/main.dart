import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';
import 'screens/onboarding_screen.dart';

void main() {
  runApp(const MyThesisApp());
}

class MyThesisApp extends StatefulWidget {
  const MyThesisApp({Key? key}) : super(key: key);

  @override
  State<MyThesisApp> createState() => _MyThesisAppState();

  static _MyThesisAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyThesisAppState>();
}

class _MyThesisAppState extends State<MyThesisApp> {
  bool _isDarkMode = false;
  bool _hasSeenOnboarding = false;

  void toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  void _completeOnboarding() {
    setState(() {
      _hasSeenOnboarding = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Thesis/Project Log',
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.grey[900],
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: _hasSeenOnboarding
          ? DashboardScreen(
              isDarkMode: _isDarkMode,
              onThemeToggle: toggleTheme,
            )
          : OnboardingScreen(
              onComplete: _completeOnboarding,
            ),
    );
  }
}
