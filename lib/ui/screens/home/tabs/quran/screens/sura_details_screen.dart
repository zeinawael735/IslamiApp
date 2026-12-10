import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/constants/app_assets.dart';
import 'package:islami_app/core/constants/app_colors.dart';
import 'package:islami_app/core/constants/app_size.dart';
import 'package:islami_app/core/constants/app_styles.dart';
import 'package:islami_app/core/utils/quran_resources.dart';

class SuraDetailsScreen extends StatefulWidget {
  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses = [];
  int index = 0;
  bool _isInitialized = false;
  String getSuraText() {
    String text = '';
    for (int i = 0; i < verses.length; i++) {
      text += " ${verses[i]} (${i + 1}) ";
    }
    return text;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      index = ModalRoute.of(context)?.settings.arguments as int? ?? 0;
      _isInitialized = true;
      getSuraDetails(index);
    }
  }

  void getSuraDetails(int index) async {
    String suraContent = await rootBundle.loadString(
      "assets/files/suras/${index + 1}.txt",
    );
    verses = suraContent.trim().split("\n");
    if (!mounted) return;
    setState(() {});
    print(suraContent);
  }

  @override
  Widget build(BuildContext context) {
    var width = AppSize.getWidth(context);
    var height = AppSize.getHeight(context);
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        title: Text(QuranResources.englishQuranSurahs[index]),
        centerTitle: true,
        foregroundColor: AppColors.gold,
        backgroundColor: AppColors.black,
      ),
      body: Stack(
        alignment: AlignmentGeometry.center,
        children: [
          Image.asset(
            AppAssets.suraQuranFrame,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Column(
            children: [
              Text(QuranResources.arabicAuranSuras[index], style: AppStyles.w70024Gold),
              SizedBox(height: height * 0.05),
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.only(
                    bottom: 0.7 * height,
                    left: 0.02 * height,
                    right: 0.02 * height,
                  ),
                  itemBuilder: (context, index) => Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      getSuraText(),
                      textAlign: .center,
                      textDirection: TextDirection.rtl,
                      style: AppStyles.w70020Gold,
                    ),
                  ),
                  separatorBuilder: (context, index) =>
                      SizedBox(height: height * 0.015),
                  itemCount: 1,
                ),
              ),
              SizedBox(height: height * 0.12),
            ],
          ),
        ],
      ),
    );
  }
}
