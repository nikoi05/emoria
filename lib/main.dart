import 'package:emoria_anki_like/features/splash/presentation/pages/splashpage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

Color primaryColor = const Color.fromARGB(255, 245, 169, 235);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashPage(),
    );
  }
}
