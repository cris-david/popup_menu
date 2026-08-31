import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const TurisgoApp());
}

class TurisgoApp extends StatelessWidget {
  const TurisgoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Turisgo',
      debugShowCheckedModeBanner:
          false, // Oculta la etiqueta de "DEBUG" en la esquina
      theme: ThemeData(
        primaryColor: const Color(0xFF5B6987),
        useMaterial3:
            true, // Habilita los componentes modernos de Material Design
      ),
      home: const HomeScreen(), // Llama a la pantalla principal
    );
  }
}
