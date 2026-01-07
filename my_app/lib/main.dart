import 'package:flutter/material.dart';
import 'package:my_app/data/Notifiers.dart';
import 'package:my_app/views/pages/chaomung_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkMoodNotifiers,
      builder: (context, isDarkMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.teal,
              brightness:
                  isDarkMode ? Brightness.dark : Brightness.light,
            ),
          ),
          home: const ChaomungPage(),
        );
      },
    );
  }
}
