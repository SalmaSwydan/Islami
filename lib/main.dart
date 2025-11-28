import 'package:flutter/material.dart';
import 'package:islami_project/ui/chapter_details/ChapterDetails.dart';
import 'package:islami_project/ui/design.dart';
import 'package:islami_project/ui/home/HomeScreen.dart';
import 'package:islami_project/ui/routes.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      darkTheme: AppThemes.darkTheme,
      themeMode: ThemeMode.dark,
      routes: {
        AppRoutes.HomeScreen.route: (context) => HomeScreen(),
        AppRoutes.ChapterDetails.route:(context)=>ChapterDetails(),
      },
      initialRoute: AppRoutes.HomeScreen.route,
    );
  }
}
