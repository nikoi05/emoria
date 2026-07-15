import 'package:emoria_anki_like/config/routes/app_routes.dart';
import 'package:emoria_anki_like/features/splash/presentation/widgets/splashcontent.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _redirectAfterSplash();
  }

  Future<void> _redirectAfterSplash() async {
    await Future.delayed(const Duration(seconds: 5));

    if (!mounted) return;

    final session = Supabase.instance.client.auth.currentSession;
    final route = session == null ? AppRoutes.landing : AppRoutes.dashboard;

    Navigator.pushReplacementNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return const SplashContent();
  }
}
