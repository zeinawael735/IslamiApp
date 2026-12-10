import 'package:flutter/material.dart';

import '../../../../../../core/constants/app_assets.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_styles.dart';

class MostRecentlyWidget extends StatelessWidget {
  const MostRecentlyWidget({super.key, required this.height, required this.width});

  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height * 0.18,
      child: ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => Container(
          width: width * 0.65,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppColors.gold,
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: .center,
                  spacing: height * 0.01,
                  children: [
                    Text(
                      "Al-Anbiya",
                      style: AppStyles.w70024Gold.copyWith(
                        color: AppColors.black,
                      ),
                    ),
                    Text(
                      "الأنبياء",
                      style: AppStyles.w70024Gold.copyWith(
                        color: AppColors.black,
                      ),
                    ),
                    Text(
                      "112 Verses ",
                      style: AppStyles.w70024Gold.copyWith(
                        fontSize: 14,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(child: Image.asset(AppAssets.mostRecentImage)),
            ],
          ),
        ),
        separatorBuilder: (context, index) => SizedBox(width: width * 0.02),
        itemCount: 114,
      ),
    );
  }
}
