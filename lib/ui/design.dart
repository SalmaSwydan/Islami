import 'package:flutter/material.dart';

class AppColor
{
  static const Color gold = Color(0xFFE2BE7F);
}
class AppImages
{
  static const String ic_stats ="assets/images/ic_stats.svg";
  static const String ic_quran= "assets/images/ic_quran.svg";
  static const String ic_radio= "assets/images/ic_radio.svg";
  static const String ic_sebha= "assets/images/ic_sebha.svg";
  static const String ic_hadeth= "assets/images/ic_hadeth.svg";
  static const String Ic_chapter ="assets/images/ic_chapter.svg";

  static const String logo= "assets/images/islami_logo.png";

  static const String default_Background="assets/images/Background.png";
  static const String leftImageBackground ="assets/images/img_left_corner.png";
  static const String rightImageBackground ="assets/images/img_right_corner.png";
  static const String bottomImageBackground ="assets/images/img_bottom_decoration.png";

}
class AppThemes{
  static var darkTheme = ThemeData(
    appBarTheme: AppBarTheme(
      color: Colors.transparent,
      titleTextStyle: TextStyle(
        color: AppColor.gold,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ) ,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColor.gold),
    ),
    colorScheme: ColorScheme.dark(
      primary: AppColor.gold,
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        color:Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(
        color:Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
        titleSmall: TextStyle(
          color:Colors.white ,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),

    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData
      (
      backgroundColor: AppColor.gold,
      selectedItemColor: Colors.white,
      selectedIconTheme: IconThemeData(
        color: Colors.white,
        size: 36,
      ),
      unselectedIconTheme: IconThemeData(
      color: Colors.black,
      size: 24,
    ),
      selectedLabelStyle: TextStyle(
        color: Colors.white,
      ),
      unselectedLabelStyle: TextStyle(
        color: Colors.black
      ),),
    bottomAppBarTheme: BottomAppBarThemeData(
      color : AppColor.gold,
    ),
    scaffoldBackgroundColor: Colors.transparent,
  );
}