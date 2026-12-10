import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_assets.dart';
import '../../../../../../core/constants/app_colors.dart';

class SearchSuraNameWidget extends StatelessWidget {
  const SearchSuraNameWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.gold, width: 2),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.gold, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.gold, width: 2),
        ),
        prefixIcon: ImageIcon(
          AssetImage(AppAssets.quranIcon),
          color: AppColors.gold,
        ),
        hintText: "Sura Name",
        hintStyle: TextStyle(
          fontSize: 16,
          fontWeight: .w700,
          color: AppColors.gold,
        ),
      ),
    );
  }
}
