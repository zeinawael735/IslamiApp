import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_assets.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_size.dart';
import '../../../../../../core/constants/app_styles.dart';
class HadethCard extends StatelessWidget {
  String title;
  String content;
   HadethCard({super.key,required this.title,required this.content});

  @override
  Widget build(BuildContext context) {
    var height = AppSize.getHeight(context);
    var width = AppSize.getWidth(context);
    return Container(
      width: width * 0.75,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.gold,
        image: DecorationImage(image: AssetImage(AppAssets.hadethFrame)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 0.05 * width,
          vertical: height * 0.06,
        ),
        child: Column(
          children: [
            Text(
              title,
              style: AppStyles.w70024Gold.copyWith(color: AppColors.black),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  content,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: AppStyles.w70016Gold.copyWith(color: AppColors.black),
                ),
              ),
            ),
            SizedBox(height: height*0.02,)
          ],
        ),
      ),
    );
  }
}
