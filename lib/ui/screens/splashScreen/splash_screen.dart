import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_assets.dart';
import 'package:islami_app/core/constants/app_routes.dart';
import 'package:islami_app/ui/screens/home/home_screen.dart';
import '../../../core/utils/onboarding_storage.dart';
import '../onboarding/on_boarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      if (!mounted) return;
      _navigateNext(context);
    });
  }

  Future<void> _navigateNext(BuildContext context) async {
    final seen = await OnboardingStorage.hasSeenOnboarding();
    if (!context.mounted) return;
    final nextRoute = seen ? AppRoutes.homeRouteName: AppRoutes.onBoardingRouteName;
    Navigator.pushReplacementNamed(context, nextRoute);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppAssets.splashScreenImage,
            width: double.infinity,
            height: double.infinity,
            fit: .cover,
          ),
          Center(child: Image.asset(AppAssets.islamiLogoImage)),
        ],
      ),
    );
  }
}
