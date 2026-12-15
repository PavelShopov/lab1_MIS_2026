import 'package:flutter/material.dart';
import 'screens/exam_list_screen.dart';

void main() {
  runApp(const ExamApp());
}

class ExamApp extends StatelessWidget {
  const ExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey, brightness: Brightness.light),
        cardTheme: const CardThemeData(
          shape: RoundedRectangleBorder(),
          elevation: 0,
          color: Colors.white,
        ),
        useMaterial3: true,
      ),
      home: const ExamListScreen(),
    );
  }
}
