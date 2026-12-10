import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_assets.dart';
import 'package:islami_app/core/constants/app_colors.dart';
import 'package:islami_app/core/constants/app_size.dart';
import 'package:islami_app/core/constants/app_styles.dart';
import 'package:islami_app/ui/screens/home/tabs/radio/widgets/radio_widget.dart';

class RadioScreen extends StatefulWidget {
  RadioScreen({super.key});

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen> {
  bool isRadioSelected = false;
  List<String> radioList = [
    "Radio Ibrahim Al-Akdar",
    "Radio Al-Qaria Yassen",
    "Radio Ahmed Al-trabulsi",
    "Radio Addokali Mohammad Alalim",
    "Radio Ibrahim Al-Akdar",
    "Radio Al-Qaria Yassen",
    "Radio Ahmed Al-trabulsi",
    "Radio Addokali Mohammad Alalim",
    "Radio Ibrahim Al-Akdar",
    "Radio Al-Qaria Yassen",
    "Radio Ahmed Al-trabulsi",
    "Radio Addokali Mohammad Alalim",
  ];
  List<String> recitersList = [
    "Ibrahim Al-Akdar",
    "Akram Alalaqmi",
    "Majed Al-Enezi",
    "Malik shaibat Alhamed",
    "Ibrahim Al-Akdar",
    "Akram Alalaqmi",
    "Majed Al-Enezi",
    "Malik shaibat Alhamed",
    "Ibrahim Al-Akdar",
    "Akram Alalaqmi",
    "Majed Al-Enezi",
    "Malik shaibat Alhamed",
  ];
  @override
  Widget build(BuildContext context) {
    var width = AppSize.getWidth(context);
    var height = AppSize.getHeight(context);
    return Padding(
      padding: EdgeInsets.all(0.04 * width),
      child: Column(
        spacing: height * 0.02,
        children: [
          Row(
            spacing: 0.046 * width,
            children: [
              Expanded(
                child: Container(
                  alignment: AlignmentGeometry.center,
                  height: 0.046 * height,

                  decoration: BoxDecoration(
                    color: AppColors.blackTransparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            isRadioSelected = !isRadioSelected;
                            setState(() {});
                          },
                          child: Container(
                            alignment: AlignmentGeometry.center,
                            decoration: BoxDecoration(
                              color: isRadioSelected
                                  ? AppColors.gold
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              "Radio",
                              style: AppStyles.w70016White.copyWith(
                                color: isRadioSelected
                                    ? AppColors.black
                                    : AppColors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            isRadioSelected = !isRadioSelected;
                            setState(() {});
                          },
                          child: Container(
                            alignment: AlignmentGeometry.center,
                            decoration: BoxDecoration(
                              color: isRadioSelected
                                  ? Colors.transparent
                                  : AppColors.gold,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              "Reciters",
                              style: AppStyles.w70016White.copyWith(
                                color: isRadioSelected
                                    ? AppColors.white
                                    : AppColors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) => RadioWidget(
                text: isRadioSelected ? radioList[index] : recitersList[index],
              ),
              separatorBuilder: (context, index) =>
                  SizedBox(height: height * 0.02),
              itemCount: isRadioSelected
                  ? radioList.length
                  : recitersList.length,
            ),
          ),
        ],
      ),
    );
  }
}
