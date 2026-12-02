import 'package:flutter/material.dart';
import '../../../widgets/lesson_results_view.dart';

class VocabResultsScreen extends StatelessWidget {
  final String lessonTitle;
  final int correctCount;
  final int errorCount;

  const VocabResultsScreen({
    super.key,
    required this.lessonTitle,
    required this.correctCount,
    required this.errorCount,
  });

  @override
  Widget build(BuildContext context) {
    return LessonResultsView(
      subtitle: 'Has terminado tu práctica de $lessonTitle',
      correctCount: correctCount,
      incorrectCount: errorCount,
      tipMessage:
          '¡Sigue practicando!\nRepasa las palabras de la lección\ny escucha su pronunciación.',
    );
  }
}
