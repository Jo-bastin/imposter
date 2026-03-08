import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ImposterGame());
}

class ImposterGame extends StatelessWidget {
  const ImposterGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Word Imposter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}
