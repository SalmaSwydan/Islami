import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_project/ui/Sura.dart';
import 'package:islami_project/ui/common/AppScreenWrapper.dart';

import '../design.dart';

class ChapterDetails extends StatefulWidget {
  ChapterDetails({super.key});

  @override
  State<ChapterDetails> createState() => _ChapterDetailsState();
}

class _ChapterDetailsState extends State<ChapterDetails> {
  List<String> verses =[];

  @override
  Widget build(BuildContext context) {
    var chapter = ModalRoute.of(context)!.settings.arguments as Chapter;
    loadVerses(chapter.chapterIndex);

    return AppScreenWrapper (
      child: Stack(
      children: [
        Container(
          color: Colors.black,
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Image.asset(
            AppImages.bottomImageBackground,
            fit: BoxFit.cover,
          ),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: 120,
            height: 320,
            child: Image.asset(
              AppImages.leftImageBackground,
              fit:BoxFit.contain,
            ),
          ),
        ),
        Align(
          alignment: Alignment.topRight,
          child: SizedBox(
            width: 120,
            height: 320,
            child: Image.asset(
              AppImages.rightImageBackground,
              fit:BoxFit.contain,
            ),
          ),
        ),
        Scaffold(
          appBar: AppBar(
            title: Text(chapter.englishName,),),
          body: Column(
                children: [
                  const SizedBox(height: 24,),
                  Center(
                    child: Text(
                      chapter.arabicName,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color:  Theme.of(context).colorScheme.primary),
                    ),
                  ),
                  Expanded(child: ListView.separated(itemBuilder:(context,index){
                   return Text(verses[index]);
                  } ,
                      separatorBuilder: (context,index) =>Container(height: 1,),
                      itemCount: verses.length))
                ],
              )
           ),
      ],
      ),
    );
  }

  void loadVerses(int chapterIndex)async {//load quran files
    String content= await rootBundle.loadString("assets/files/$chapterIndex.txt");
    List<String> lines= content.trim().split("\n");
    print('chapter $chapterIndex loaded from file');
    setState(() {
      verses=lines;
    });
  }
}
