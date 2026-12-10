import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/ui/screens/home/tabs/time/widgets/prayer_item.dart';

import '../../../../../../core/constants/app_assets.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_styles.dart';

class PrayerTimeWidget extends StatelessWidget {
  const new({super.key, required this.height, required this.width});

  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height * 0.35,
      width: width * 0.9,
      decoration: BoxDecoration(
        color: AppColors.brownGold,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Stack(
        alignment: AlignmentGeometry.bottomCenter,
        children: [
          Image.asset(
            AppAssets.foregroundTimeImage,
            height: double.infinity,
            fit: BoxFit.fill,
          ),

          Padding(
            padding: EdgeInsets.all(width * 0.02),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          spacing: height * 0.01,
                          children: [
                            Text("16 Jul,", style: AppStyles.w70016White),
                            Text("2024", style: AppStyles.w70016White),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          spacing: height * 0.01,
                          children: [
                            Text(
                              "Pray Time",
                              style: AppStyles.w70016White.copyWith(
                                color: AppColors.blackTransparent2,
                                fontSize: 20,
                              ),
                            ),
                            Text(
                              "Tuesday",
                              style: AppStyles.w70016White.copyWith(
                                color: AppColors.blackTransparent3,
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          spacing: height * 0.01,
                          children: [
                            Text("09 Muh,", style: AppStyles.w70016White),
                            Text("1446", style: AppStyles.w70016White),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: CarouselSlider.builder(
                    itemCount: 5,
                    itemBuilder: (context, index, realIndex) =>
                        PrayerItem(width: width, height: height,index: index,),
                    options: CarouselOptions(
                      autoPlay: false,
                      enlargeCenterPage: true,
                      viewportFraction: 0.3,
                      height: height * 0.16,
                      enlargeFactor: 0.2,
                    ),
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: "Next Pray ",
                                  style: AppStyles.w70016White.copyWith(
                                    color: AppColors.blackTransparent2,
                                  ),
                                ),
                                TextSpan(
                                  text: "- 02:32",
                                  style: AppStyles.w70016White.copyWith(
                                    color: AppColors.black,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.volume_off, color: AppColors.black),
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
