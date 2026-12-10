import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_assets.dart';
import 'package:islami_app/core/constants/app_size.dart';
import 'package:islami_app/core/constants/app_styles.dart';

class SebhaScreen extends StatefulWidget {
  const SebhaScreen({super.key});

  @override
  State<SebhaScreen> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<SebhaScreen> {
  double turns = 0;
  int counter = 0;

  String zekrText() {
    String text = 'سبحان اللّه';
    if (counter > 33 && counter <= 66) {
      text = "الحمدلّله";
    } else if (counter > 66 && counter < 100) {
      text = "اللّه اكبر";
    } else if (counter == 100) {
      text = "لا اله الا اللّه ";
    }
    setState(() {});
    return text;
  }

  @override
  Widget build(BuildContext context) {
    var height = AppSize.getHeight(context);
    return Padding(
      padding: EdgeInsets.all(height * 0.02),
      child: Center(
        child: Column(
          children: [
            Text(
              "سبح ب اسم ربّك الاْ علي",
              style: AppStyles.w70016White.copyWith(fontSize: 36),
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      turns += 1 / 33;
                      if (counter < 100) {
                        counter++;
                      } else {
                        counter = 0;
                      }
                    });
                  },
                  child: Column(
                    children: [
                      Image.asset(AppAssets.dalaya),
                      AnimatedRotation(
                        turns: turns,
                        duration: const Duration(milliseconds: 200),
                        child: Image.asset(AppAssets.sebhaBody),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: height*0.25,
                  child: Column(
                    spacing: height * 0.02,
                    children: [
                      Text(
                        zekrText(),
                        style: AppStyles.w70016White.copyWith(fontSize: 36),
                      ),
                      Text(
                        "$counter",
                        style: AppStyles.w70016White.copyWith(fontSize: 36),
                      ),
                    ],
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
