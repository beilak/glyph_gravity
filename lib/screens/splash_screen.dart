import 'dart:async';

import 'package:flutter/material.dart';

import '../app/app_routes.dart';
import '../app/theme.dart';
import '../game/rendering/procedural_background.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1450), () {
      if (mounted) Navigator.pushReplacementNamed(context, AppRoutes.menu);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ProceduralBackground(
        seed: 818,
        density: 52,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '@',
                style: TextStyle(color: AppColors.cyan, fontSize: 54),
              ),
              const SizedBox(height: 14),
              Text(
                'GLYPH GRAVITY',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 10),
              const Text(
                'calibrating the quiet field...',
                style: TextStyle(color: AppColors.muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
