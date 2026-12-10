import 'package:flutter/material.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_styles.dart';
import '../../../../../../core/utils/prayer_model.dart';

class PrayerItem extends StatelessWidget {
  PrayerItem({super.key, required this.width, required this.height,required this.index});
final int index;
  final double width;
  final double height;
   List<PrayerModel>prayers=[
  PrayerModel(salahName: "FAJR", pmOrAm: "AM", time: "5:08"),
  PrayerModel(salahName: "DUHR", pmOrAm: "PM", time: "11:49"),
  PrayerModel(salahName: "ASR", pmOrAm: "PM", time: "2:36"),
  PrayerModel(salahName: "MAGHRIB", pmOrAm: "PM", time: "4:55"),
  PrayerModel(salahName: "ISHA", pmOrAm: "PM", time: "6:18"),

  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width * 0.3,
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.015,
        vertical: height * 0.01,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.black, AppColors.brownGold2],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: height * 0.004,
        children: [
          Text(
            prayers[index].salahName,
            style: AppStyles.w70016White,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              prayers[index].time,
              style: AppStyles.w70016White.copyWith(fontSize: 26),
              maxLines: 1,
            ),
          ),
          Text(
            prayers[index].pmOrAm,
            style: AppStyles.w70016White,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
