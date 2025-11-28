import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../design.dart';

class AppScreenWrapper extends StatelessWidget {
  Widget child;
  String backgroundImagePath;
  AppScreenWrapper({required this.child,
    this.backgroundImagePath=AppImages.default_Background,
    super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(
              backgroundImagePath
          ))
      ),
      child:child,
    );;
  }
}
