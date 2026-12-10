import 'package:flutter/material.dart';
import 'package:islami_app/core/constants/app_routes.dart';
import 'package:islami_app/ui/screens/home/tabs/quran/widgets/sura_item.dart';

class SuraListWidget extends StatelessWidget {
  const SuraListWidget({super.key, required this.height, required this.width});

  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) => InkWell(
        onTap: () =>
            Navigator.of(context)
                .pushNamed(AppRoutes.suraDetailsRouteName, arguments: index),
        child: SuraItem(height: height, index: index),
      ),
      separatorBuilder: (context, index) =>
          Divider(indent: width * 0.1, endIndent: width * 0.1, thickness: 2),
      itemCount: 114,
    );
  }
}
