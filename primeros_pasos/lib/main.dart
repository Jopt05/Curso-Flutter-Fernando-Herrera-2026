import 'package:flutter/material.dart';
import 'package:primeros_pasos/presentation/screens/counter_functions_screen.dart';
// import 'package:primeros_pasos/presentation/screens/counter_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Remover el banner de debug
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.yellow
      ),
      // home: const CounterScreen(),
      home: const CounterFunctionsScreen(),
    );
  }
}
