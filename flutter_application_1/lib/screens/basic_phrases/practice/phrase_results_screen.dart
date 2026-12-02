import 'package:flutter/material.dart';
import '../../../widgets/lesson_results_view.dart';

class PhraseResultsScreen extends StatelessWidget {
  final String categoria;
  final int totalQuestions;
  final int correctCount;

  const PhraseResultsScreen({
    super.key,
    required this.categoria,
    required this.totalQuestions,
    required this.correctCount,
  });

  @override
  Widget build(BuildContext context) {
    final incorrectCount = (totalQuestions - correctCount).clamp(0, totalQuestions);
    return LessonResultsView(
      subtitle: 'Has terminado tu práctica de $categoria',
      correctCount: correctCount,
      incorrectCount: incorrectCount,
      tipMessage:
          '¡Sigue practicando!\nRepasa las frases que\naún necesitas dominar.',
    );
  }
}
