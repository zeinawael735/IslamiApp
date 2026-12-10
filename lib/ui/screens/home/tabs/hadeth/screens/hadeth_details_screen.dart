import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_colors.dart';
import 'package:islami_app/core/constants/app_styles.dart';
import 'package:islami_app/core/models/hadeth_model.dart';

import '../../../../../../core/constants/app_assets.dart';
import '../../../../../../core/constants/app_size.dart';

class HadethDetailsScreen extends StatelessWidget {
  const HadethDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = AppSize.getWidth(context);
    var height = AppSize.getHeight(context);
    HadethModel hadethModel=ModalRoute.of(context)?.settings.arguments as HadethModel;
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        foregroundColor: AppColors.gold,
        centerTitle: true,
        backgroundColor: AppColors.black,
        title: Text("Hadith ${hadethModel.index+1}",style: AppStyles.w70020Gold,),
      ),
      body:  Stack(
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
              Text(hadethModel.titles[hadethModel.index], style: AppStyles.w70024Gold),
              SizedBox(height: height * 0.02),
              Expanded(
                child:SingleChildScrollView(
                  child: Container(
                    padding: EdgeInsets.all(height*0.02),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(hadethModel.content[hadethModel.index]
                      ,
                      textAlign: .center,
                      textDirection: TextDirection.rtl,
                      style: AppStyles.w70020Gold,
                    ),
                  ),
                )
              ),
              SizedBox(height: height * 0.12),
            ],
          ),
        ],
      ),
    );
  }
}
