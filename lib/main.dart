import 'package:flutter/material.dart';
import 'home_page.dart';

// ✅ Global Dark Mode State
ValueNotifier<bool> isDarkMode = ValueNotifier(false);

void main() {
  runApp(const CampusFeedbackApp());
}

class CampusFeedbackApp extends StatelessWidget {
  const CampusFeedbackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkMode,
      builder: (context, dark, _) {
        return AnimatedTheme(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
          data: dark
              ? ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            colorSchemeSeed: Colors.deepPurple,
          )
              : ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            colorSchemeSeed: Colors.indigo,
          ),
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            home: const HomePage(),
          ),
        );
      },
    );
  }
}