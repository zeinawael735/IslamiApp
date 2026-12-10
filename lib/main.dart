import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_routes.dart';
import 'package:islami_app/ui/screens/home/home_screen.dart';
import 'package:islami_app/ui/screens/home/tabs/hadeth/screens/hadeth_details_screen.dart';
import 'package:islami_app/ui/screens/home/tabs/quran/screens/sura_details_screen.dart';
import 'package:islami_app/ui/screens/onboarding/on_boarding_screen.dart';
import 'package:islami_app/ui/screens/splashScreen/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
    home: SplashScreen(),
      initialRoute:AppRoutes.splashRouteName,
      routes: {
        AppRoutes.splashRouteName :(context) => SplashScreen(),
        AppRoutes.homeRouteName: (context) => const HomeScreen(),
       AppRoutes.onBoardingRouteName :(context) => OnBoardingScreen(),
        AppRoutes.suraDetailsRouteName:(context) => SuraDetailsScreen(),
        AppRoutes.hadethDetailsRouteName:(context) =>HadethDetailsScreen()
      },
    );
  }
}
