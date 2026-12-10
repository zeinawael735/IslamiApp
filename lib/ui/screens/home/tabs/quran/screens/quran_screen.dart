import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_colors.dart';
import 'package:islami_app/core/constants/app_size.dart';
import 'package:islami_app/core/constants/app_styles.dart';
import 'package:islami_app/ui/screens/home/tabs/quran/widgets/most_recently_widget.dart';
import 'package:islami_app/ui/screens/home/tabs/quran/widgets/search_sura_name_widget.dart';
import 'package:islami_app/ui/screens/home/tabs/quran/widgets/sura_list_widget.dart';

class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = AppSize.getWidth(context);
    var height = AppSize.getHeight(context);
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: .start,
          spacing: height * 0.02,
          children: [
            SearchSuraNameWidget(),
            Text("Most Recently", style: AppStyles.w70016White),
            MostRecentlyWidget(height: height, width: width),
      
            Text(
              "Suras List",
              style: AppStyles.w60016Gold.copyWith(color: AppColors.white),
            ),
      
            SuraListWidget(height: height, width: width),
          ],
        ),
      ),
    );
  }
}
