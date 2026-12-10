import 'package:flutter/material.dart';
import 'package:islami_app/core/utils/azkar_model.dart';

import '../../../../../../core/constants/app_assets.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_styles.dart';

class AzkarWidget extends StatelessWidget {
  AzkarWidget({super.key, required this.width, required this.height});

  final double width;
  final double height;
  List<AzkarModel>azkar=[
    AzkarModel(imagePath: AppAssets.lantern1, zekrCategory: "Evening Azkar"),
    AzkarModel(imagePath: AppAssets.lantern2, zekrCategory: "Morning Azkar"),
    AzkarModel(imagePath: AppAssets.lantern3, zekrCategory: "Sleeping Azkar"),
    AzkarModel(imagePath: AppAssets.lantern4, zekrCategory: "Waking up Azkar"),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: azkar.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: width * 0.05,
        mainAxisSpacing: height * 0.02,
        childAspectRatio: 0.71428,
      ),
      itemBuilder: (context, index) => Container(
        height: 259,
        width: 185,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.gold, width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Image.asset(azkar[index].imagePath ),
            Text(
              azkar[index].zekrCategory,
              style: AppStyles.w70020Gold.copyWith(color: AppColors.white),
            ),
          ],
        ),
      ),
    );
  }
}
