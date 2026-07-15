import 'package:emoria_anki_like/config/assets/app_vectos.dart';
import 'package:emoria_anki_like/config/routes/app_routes.dart';
import 'package:emoria_anki_like/config/theme/app_colors.dart';
import 'package:emoria_anki_like/features/Landing/presentation/widgets/animation_init.dart';
import 'package:emoria_anki_like/features/Landing/presentation/widgets/hoverbtn.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});
  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  static const TextStyle _featureTextStyle = TextStyle(
    color: Colors.white,
    fontSize: 19,
    fontWeight: FontWeight.w500,
    fontFamily: 'Comfortaa',
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _redirectAuthenticatedUser();
    });
  }

  void _redirectAuthenticatedUser() {
    final session = Supabase.instance.client.auth.currentSession;
    if (session == null || !mounted) return;

    Navigator.of(context).pushReplacementNamed(AppRoutes.dashboard);
  }

  Widget _featurePill({
    required IconData icon,
    required String label,
    bool highlighted = false,
    Duration delay = Duration.zero,
  }) {
    return AnimationWidget(
      delay: delay,
      beginOffset: const Offset(0, 0.22),
      child: Container(
        width: 282,
        height: 51,
        decoration: BoxDecoration(
          color: Color.fromRGBO(255, 107, 107, highlighted ? 0.16 : 0.13),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withValues(alpha: highlighted ? 0.22 : 0.18),
            width: 1,
          ),
          boxShadow: highlighted
              ? [
                  BoxShadow(
                    color: Colors.white.withValues(alpha: 0.12),
                    blurRadius: 12,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            const SizedBox(width: 18),
            Icon(icon, color: Colors.white, size: 30),
            const SizedBox(width: 24),
            Expanded(
              child: FittedBox(
                alignment: Alignment.centerLeft,
                fit: BoxFit.scaleDown,
                child: Text(label, style: _featureTextStyle),
              ),
            ),
            const SizedBox(width: 18),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.landingGradient),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            // Logo
            AnimationWidget(
              duration: const Duration(milliseconds: 850),
              beginOffset: const Offset(0, -0.08),
              beginScale: 0.9,
              curve: Curves.easeOutBack,
              child: Image.asset(
                AppVectors.splashIcon,
                width: 149,
                height: 180,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 20),
            // titles
            const AnimationWidget(
              delay: Duration(milliseconds: 120),
              child: Column(
                children: [
                  Text(
                    "Emoria",
                    style: TextStyle(
                      color: AppColors.splashText,
                      fontSize: 60,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Comfortaa',
                    ),
                  ),
                  Text(
                    "Remember what Matters",
                    style: TextStyle(
                      color: AppColors.splashText,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Comfortaa',
                    ),
                  ),
                  Text(
                    "A spaced repetition app designed to",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Comfortaa',
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "help you retain knowledge long-term.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Comfortaa',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // features showcase
            Column(
              children: [
                _featurePill(
                  icon: Icons.psychology,
                  label: 'Smart Space Repetition',
                  highlighted: true,
                  delay: const Duration(milliseconds: 260),
                ),
                const SizedBox(height: 20),
                _featurePill(
                  icon: Icons.library_books_outlined,
                  label: 'Create and Organize Decks',
                  delay: const Duration(milliseconds: 380),
                ),
                const SizedBox(height: 20),
                _featurePill(
                  icon: Icons.ads_click_outlined,
                  label: 'Track your learning progress',
                  delay: const Duration(milliseconds: 500),
                ),
                const SizedBox(height: 44),
                // Primary CTA - Get Started (Register)
                AnimationWidget(
                  delay: const Duration(milliseconds: 640),
                  beginOffset: const Offset(0, 0.28),
                  child: HoverBtn(
                    text: 'Get Started',
                    icon: Icons.arrow_forward_rounded,
                    width: 280,
                    height: 64,
                    fontSize: 19,
                    backgroundColor: const Color(0xFFD78989),
                    onPressed: () {
                      Navigator.of(context).pushNamed(AppRoutes.register);
                    },
                  ),
                ),
                const SizedBox(height: 14),
                // Secondary CTA - Log In
                AnimationWidget(
                  delay: const Duration(milliseconds: 720),
                  beginOffset: const Offset(0, 0.28),
                  child: Container(
                    width: 280,
                    height: 64,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.85),
                        width: 2.2,
                      ),

                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pushNamed(AppRoutes.login);
                        },
                        borderRadius: BorderRadius.circular(18),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(width: 6),
                              const Text(
                                'Log In',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Comfortaa',
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Icon(
                                Icons.login_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
