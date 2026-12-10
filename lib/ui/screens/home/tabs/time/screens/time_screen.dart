import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_size.dart';
import 'package:islami_app/core/constants/app_styles.dart';
import 'package:islami_app/core/utils/prayer_model.dart';
import '../widgets/azkar_widget.dart';
import '../widgets/prayer_time_widget.dart';

class TimeScreen extends StatelessWidget {
   TimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = AppSize.getHeight(context);
    var width = AppSize.getWidth(context);
    return SingleChildScrollView(
      child: Padding(
        padding:  EdgeInsets.all(width*0.05),
        child: Column(
          spacing: height*0.02,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            PrayerTimeWidget(height: height, width: width),
            Align(
              alignment: AlignmentGeometry.centerStart,
                child: Text("Azkar",style: AppStyles.w70016White.copyWith(),)),
            AzkarWidget(width: width, height: height),

          ],
        ),
      ),
    );
  }
}
