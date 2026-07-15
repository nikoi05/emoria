import 'package:emoria_anki_like/config/routes/app_routes.dart';
import 'package:emoria_anki_like/features/splash/presentation/widgets/splashcontent.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    // Call your navigation here
    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;

      Navigator.pushReplacementNamed(context, AppRoutes.landing);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const SplashContent();
  }
}
