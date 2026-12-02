import 'package:flutter/material.dart';
import '../../widgets/lesson_results_view.dart';

class KanaResultsScreen extends StatelessWidget {
  final int totalQuestions;
  final int correctCount;

  const KanaResultsScreen({
    super.key,
    required this.totalQuestions,
    required this.correctCount,
  });

  @override
  Widget build(BuildContext context) {
    final incorrectCount =
        (totalQuestions - correctCount).clamp(0, totalQuestions);
    return LessonResultsView(
      subtitle: 'Has terminado tu lección',
      correctCount: correctCount,
      incorrectCount: incorrectCount,
      tipMessage:
          '¡Sigue practicando!\nRepasa los caracteres que\naún necesitas dominar.',
    );
  }
}
