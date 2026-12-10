import 'package:flutter/material.dart';

import '../../../../../../core/constants/app_assets.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_styles.dart';
import '../../../../../../core/utils/quran_resources.dart';

class SuraItem extends StatelessWidget {
   SuraItem({super.key, required this.height,required this.index});
   int index;

  final double height;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Stack(
        alignment: AlignmentGeometry.center,
        children: [
          Image.asset(AppAssets.suraFrameImage),

          Text(
            "${index + 1}",
            style: AppStyles.w70020Gold.copyWith(color: AppColors.white),
          ),
        ],
      ),
      title: Padding(
        padding: EdgeInsets.only(bottom: height * 0.01),
        child: Text(
          QuranResources.englishQuranSurahs[index],
          style: AppStyles.w70020Gold.copyWith(color: AppColors.white),
        ),
      ),
      subtitle: Text(
        "${QuranResources.AyaNumber[index]}  Verses",
        style: AppStyles.w70016White.copyWith(fontSize: 14),
      ),
      trailing: Text(
        QuranResources.arabicAuranSuras[index],
        style: AppStyles.w70020Gold.copyWith(color: AppColors.white),
      ),
    );
  }
}
