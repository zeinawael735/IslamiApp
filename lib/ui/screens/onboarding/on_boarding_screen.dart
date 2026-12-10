import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/core/constants/app_assets.dart';
import 'package:islami_app/core/constants/app_colors.dart';
import 'package:islami_app/core/constants/app_routes.dart';
import 'package:islami_app/core/utils/onboarding_storage.dart';
import 'package:islami_app/ui/screens/home/home_screen.dart';
import '../../../core/constants/app_styles.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});
  static const String routeName = "onboarding";

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}


class _OnBoardingScreenState extends State<OnBoardingScreen> {

  List<PageViewModel> pages = [
    PageViewModel(
        image: Image.asset(AppAssets.ayaImage),
        title: "Welcome To Islami App",
        body: "",
        decoration: _pageDecoration()
    ),
    PageViewModel(
        image: Image.asset(AppAssets.mosqueImage),
        title: "Welcome To Islami App",
        body: "We Are Very Excited To Have You In Our Community",
        decoration: _pageDecoration()
    ),
    PageViewModel(
        image: Image.asset(AppAssets.bookImage),
        title: "Reading the Quran",
        body: "Read, and your Lord is the Most Generous",
        decoration: _pageDecoration()
    ),
    PageViewModel(
        image: Image.asset(AppAssets.handsImage),
        title: "Bearish",
        body: "Praise the name of your Lord, the Most High",
        decoration: _pageDecoration()
    ),
    PageViewModel(
        image: Image.asset(AppAssets.micImage),
        title: "Holy Quran Radio",
        body: "You can listen to the Holy Quran Radio through the application for free and easily",
        decoration: _pageDecoration()
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalHeader: SafeArea(child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Image.asset(AppAssets.islamiOnboardingImage,height: 140,),
      )),
      globalBackgroundColor: AppColors.black,
      pages: pages,
      showNextButton: true,
      showBackButton: true,
      back: Text("Back",style: AppStyles.w60016Gold),
      next:  Text("Next",style: AppStyles.w60016Gold),

      done: const Text("Done", style:AppStyles.w60016Gold),
      onDone: () async {
        await OnboardingStorage.setSeenOnboarding();
        if (!context.mounted) return;
       Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
      },
      dotsDecorator: DotsDecorator(
        color:   AppColors.gold,
        activeColor: AppColors.gold,
        activeSize: Size(25 , 10),
        activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10)
        ),
      )
    );
  }
}

PageDecoration _pageDecoration() {
  return PageDecoration(
    titleTextStyle: AppStyles.w70024Gold,
    bodyTextStyle: AppStyles.w70020Gold,
    imagePadding: EdgeInsets.only(top: 110),
    imageFlex: 3,
    bodyAlignment: .center,
  );
}
