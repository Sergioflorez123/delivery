import 'package:flutter/material.dart';

import '../routes/app_routes.dart';

/// Frame Figma: **Splash screen** — gradiente rojo, logo Foodgo y burgers abajo (imagen en asset).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const _navDelay = Duration(milliseconds: 1400);

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(_navDelay, () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Color de respaldo mientras pinta el PNG (rojo del gradiente inferior).
    const fallbackRed = Color(0xFFC4151F);

    return Scaffold(
      backgroundColor: fallbackRed,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/splash_hero.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            gaplessPlayback: true,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFFFF6B6B),
                      Color(0xFFE31837),
                      Color(0xFFB01018),
                    ],
                  ),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Foodgo',
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 52,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
