import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_assets.dart';
import 'package:islami_app/core/constants/app_colors.dart';
import 'package:islami_app/ui/screens/home/tabs/hadeth/screens/hadeth_screen.dart';
import 'package:islami_app/ui/screens/home/tabs/quran/screens/quran_screen.dart';
import 'package:islami_app/ui/screens/home/tabs/radio/screens/radio_screen.dart';
import 'package:islami_app/ui/screens/home/tabs/sebha/sebha_screen.dart';
import 'package:islami_app/ui/screens/home/tabs/time/screens/time_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static String routeName = "HOME";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<Widget> tabList = [
    QuranScreen(),
    HadethScreen(),
    SebhaScreen(),
    RadioScreen(),
    TimeScreen(),
  ];
  List<String> backgroundImages = [
    AppAssets.quranBg,
    AppAssets.hadethBg,
    AppAssets.sebhaBg,
    AppAssets.radioBg,
    AppAssets.timeBg,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedIndex,
        onTap: (value) {
          selectedIndex = value;
          setState(() {});
        },
        backgroundColor: AppColors.gold,
        selectedItemColor: AppColors.white,
        selectedLabelStyle: TextStyle(color: AppColors.white),
        items: [
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage(AppAssets.quranIcon)),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage(AppAssets.hadethIcon)),
            label: "Hadeth",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage(AppAssets.necklaceIcon)),
            label: "Sebha",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage(AppAssets.radioIcon)),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage(AppAssets.timeIcon)),
            label: "Time",
          ),
        ],
      ),
      body: Stack(
        children: [
          Image.asset(backgroundImages[selectedIndex],width: double.infinity,height: double.infinity,fit: BoxFit.cover,),
          SafeArea(
            child: Column(
              children: [
                Center(child: Image.asset(AppAssets.islamiOnboardingImage)),
                Expanded(child: tabList[selectedIndex]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
