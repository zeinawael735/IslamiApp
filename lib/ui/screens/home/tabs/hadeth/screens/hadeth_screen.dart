import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/constants/app_routes.dart';
import 'package:islami_app/core/models/hadeth_model.dart';
import 'package:islami_app/ui/screens/home/tabs/hadeth/widgets/hadeth_card.dart';

class HadethScreen extends StatefulWidget {
   HadethScreen({super.key,});
   


  @override
  State<HadethScreen> createState() => _HadethScreenState();
}

class _HadethScreenState extends State<HadethScreen> {
List<String>title=[];
List<String>content=[];



  void getHadethDetails() async {
  for(int i=1;i<=50;i++){
    String hadethContent = await rootBundle.loadString(
      "assets/files/hadeeth/h$i.txt",
    );
    List<String> lines = hadethContent.trim().split("\n");
    title.add(lines.first.trim());
    content.add(lines.sublist(1).join("\n").trim());

  }
  if (!mounted) return;
  setState(() {});

  }

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    getHadethDetails();
  }
  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: title.length,
      itemBuilder: (context, index, realIndex) => InkWell(
        onTap: (){
          Navigator.of(context).pushNamed(AppRoutes.hadethDetailsRouteName,arguments: HadethModel(titles: title, content: content, index: index));
        },
          child: HadethCard(title: title[index], content:content[index],)),
      options: CarouselOptions(
        autoPlay: false,
        enlargeCenterPage: true,
        viewportFraction: 0.8,
        height: double.infinity,
        enlargeFactor: 0.3,
      ),
    );
  }
}
