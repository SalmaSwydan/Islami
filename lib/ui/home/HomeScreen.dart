import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:islami_project/ui/common/AppScreenWrapper.dart';
import 'package:islami_project/ui/design.dart';
import 'package:islami_project/ui/home/hadeth/HadethContent.dart';
import 'package:islami_project/ui/home/prayers/PrayerContent.dart';
import 'package:islami_project/ui/home/quran/QuranContent.dart';
import 'package:islami_project/ui/home/radio/RadioContent.dart';
import 'package:islami_project/ui/home/sebha/SebhaContent.dart';

class HomeScreen extends StatefulWidget {
  static const String RouteName = 'Home';
 HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTabIndex=0;

  @override
  Widget build(BuildContext context) {
    return AppScreenWrapper(
      child: Scaffold(
        appBar: AppBar(),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex:1,
              child: Image.asset(AppImages.logo,
                height: double.infinity,
                fit:BoxFit.fitHeight,
              ),
            ),
            Expanded(
              flex:8,
              child:Container(
                padding:EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 18),
                  child: tabs[selectedTabIndex]
              ),
            )
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedTabIndex,
          onTap:(index){
            setState(() {
              selectedTabIndex=index;
            });
        },
          items: [
            BottomNavigationBarItem(
              backgroundColor: AppColor.gold,
              icon: Image(image: Svg(
                AppImages.ic_quran),height: 24, width: 24),
              label: "Quran",
            ),
            BottomNavigationBarItem(
              backgroundColor: AppColor.gold,
              icon: Image(image: Svg(
                AppImages.ic_hadeth),height: 24, width: 24),
              label: "Hadeth",
            ),
            BottomNavigationBarItem(
              backgroundColor: AppColor.gold,
              icon: Image(image : Svg(
                  AppImages.ic_radio),height: 24, width: 24),
              label: "Radio",
            ),
            BottomNavigationBarItem(
              backgroundColor: AppColor.gold,
              icon:Image(image : Svg(
                AppImages.ic_sebha),height: 24, width: 24),
              label: "Mention",
            ),
            BottomNavigationBarItem(
              backgroundColor: AppColor.gold,
              icon: Image(image : Svg(
                  AppImages.ic_stats),height: 24, width: 24),
              label: "Prayer",
            ),
          ],
        ),
      ),
    );
  }
  List<Widget> tabs=[
    QuranContent(),
    HadethContent(),
    RadioContent(),
    SebhaContent(),
    PrayerContent(),
  ];
}
