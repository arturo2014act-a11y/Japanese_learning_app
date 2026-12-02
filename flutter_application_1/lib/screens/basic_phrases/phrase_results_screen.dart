import 'package:flutter/material.dart';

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
    final incorrectCount = totalQuestions - correctCount;
    final percentage = totalQuestions > 0
        ? (correctCount / totalQuestions * 100).round()
        : 0;

    String title;
    if (percentage == 100) {
      title = '¡Perfecto!';
    } else if (percentage >= 80) {
      title = '¡Excelente!';
    } else if (percentage >= 60) {
      title = '¡Buen trabajo!';
    } else {
      title = '¡Sigue practicando!';
    }

    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF273B68),
                  fontFamily: 'Nunito',
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Has terminado tu práctica de $categoria',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF5D6B82),
                  fontFamily: 'Nunito',
                ),
              ),
              const SizedBox(height: 40),
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF4CAF50),
                    width: 8,
                  ),
                ),
                child: Center(
                  child: Text(
                    '$percentage%',
                    style: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF273B68),
                      fontFamily: 'Nunito',
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _StatBox(
                    label: 'Correctas',
                    value: '$correctCount',
                    color: const Color(0xFF4CAF50),
                  ),
                  const SizedBox(width: 24),
                  _StatBox(
                    label: 'Incorrectas',
                    value: '$incorrectCount',
                    color: const Color(0xFFE53935),
                  ),
                ],
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF383838),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Volver a la lección',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Nunito',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatBox({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.4), width: 1.5),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
              fontFamily: 'Nunito',
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF5D6B82),
              fontFamily: 'Nunito',
            ),
          ),
        ],
      ),
    );
  }
}
