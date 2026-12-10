import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_assets.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/constants/app_size.dart';
import '../../../../../../core/constants/app_styles.dart';

class RadioWidget extends StatefulWidget {
   RadioWidget({super.key,required this.text});
String text;

  @override
  State<RadioWidget> createState() => _RadioWidgetState();
}

class _RadioWidgetState extends State<RadioWidget> {
   bool isOn=false;
   bool isSoundOn=false;

  @override
  Widget build(BuildContext context) {
    var width = AppSize.getWidth(context);
    var height = AppSize.getHeight(context);
    return Container(
      width: 0.9 * width,
      height: height * 0.156,
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        alignment: AlignmentGeometry.bottomCenter,
        children: [
      Positioned(
        bottom: isOn?-32:0 ,
      child: Image.asset(
      isOn ? AppAssets.onRadio : AppAssets.ofRadio,

      )),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,

            children: [
              Text(
                widget.text,
                style: AppStyles.w70020Gold.copyWith(color: AppColors.black),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      isOn=!isOn;
                      setState(() {

                      });
                    },
                    icon: Icon(isOn?Icons.pause:
                      Icons.play_arrow,
                      size: 50,
                      color: AppColors.black,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      isSoundOn=!isSoundOn;
                      setState(() {

                      });
                    },
                    icon: Icon(isSoundOn?
                      Icons.volume_up_rounded:Icons.volume_off,
                      size: 40,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
