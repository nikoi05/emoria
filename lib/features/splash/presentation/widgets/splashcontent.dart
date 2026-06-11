import 'package:emoria_anki_like/config/assets/app_vectos.dart';
import 'package:emoria_anki_like/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SplashContent extends StatefulWidget {
  const SplashContent({super.key});

  @override
  State<SplashContent> createState() => _SplashContentState();
}

class _SplashContentState extends State<SplashContent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoOpacity;
  late final Animation<double> _logoScale;
  late final Animation<Offset> _titleOffset;
  late final Animation<double> _titleOpacity;
  late final Animation<double> _loadingOpacity;
  late final Animation<Offset> _footerOffset;
  late final Animation<double> _footerOpacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..forward();

    _logoOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
    );
    _logoScale = Tween<double>(begin: 0.86, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOutBack),
      ),
    );
    _titleOffset = Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.25, 0.75, curve: Curves.easeOutCubic),
          ),
        );
    _titleOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.25, 0.75, curve: Curves.easeOut),
    );
    _loadingOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.45, 0.9, curve: Curves.easeOut),
    );
    _footerOffset = Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.55, 1, curve: Curves.easeOutCubic),
          ),
        );
    _footerOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.55, 1, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.splashBackground,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Wrap the splash widgets (column children) in a container
            Container(
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 100),
                  FadeTransition(
                    opacity: _logoOpacity,
                    child: ScaleTransition(
                      scale: _logoScale,
                      child: Image.asset(
                        AppVectors.splashIcon,
                        width: 208,
                        height: 248,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  FadeTransition(
                    opacity: _titleOpacity,
                    child: SlideTransition(
                      position: _titleOffset,
                      child: const Column(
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
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 80),
                  FadeTransition(
                    opacity: _loadingOpacity,
                    child: const SizedBox(
                      width: 32,
                      height: 32,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.splashText,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 138),
                  FadeTransition(
                    opacity: _footerOpacity,
                    child: SlideTransition(
                      position: _footerOffset,
                      child: const Text(
                        "built by Niko dedicated to Emilia",
                        style: TextStyle(
                          color: AppColors.splashText,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Comfortaa',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
