import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:islami_project/ui/Sura.dart';
import 'package:islami_project/ui/design.dart';
import 'package:islami_project/ui/routes.dart';

class ChapterRow extends StatelessWidget {
  final Chapter chapter;

  const ChapterRow({
    required this.chapter,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.ChapterDetails.route,
          arguments:chapter,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: Svg(
                        AppImages.Ic_chapter,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  child: Text("${chapter.chapterIndex}"),
                ),
                const SizedBox(width: 24),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(chapter.englishName),
                    const SizedBox(height: 8),
                    Text(
                      '${chapter.versesNumber} verses',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ],
                ),
              ],
            ),
            Text(
              chapter.arabicName,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
