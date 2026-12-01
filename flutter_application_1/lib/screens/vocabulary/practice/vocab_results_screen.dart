import 'package:flutter/material.dart';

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
    final totalAttempts = correctCount + errorCount;
    final percentage =
        totalAttempts > 0 ? (correctCount / totalAttempts * 100).round() : 0;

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
                'Has terminado tu práctica de $lessonTitle',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF5D6B82),
                  fontFamily: 'Nunito',
                ),
              ),
              const SizedBox(height: 40),

              // Círculo con el porcentaje de precisión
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
              const SizedBox(height: 32),

              // Tarjetas de aciertos y errores
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      icon: Icons.check_circle_outline,
                      iconColor: const Color(0xFF4CAF50),
                      count: correctCount,
                      label: 'Aciertos',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatCard(
                      icon: Icons.cancel_outlined,
                      iconColor: const Color(0xFFE53935),
                      count: errorCount,
                      label: 'Errores',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Tarjeta de consejo
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3CD),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.lightbulb_outline,
                      color: Color(0xFFFF9800),
                      size: 28,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '¡Sigue practicando!\nRepasa las palabras de la lección\ny escucha su pronunciación.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF5D6B82),
                          height: 1.4,
                          fontFamily: 'Nunito',
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Botón para regresar a la pantalla de vocabulario
              MaterialButton(
                minWidth: double.infinity,
                height: 56,
                color: const Color(0xFF4CAF50),
                textColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Continuar',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Nunito',
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required int count,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFDCE2EC)),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(height: 8),
          Text(
            '$count',
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF273B68),
              fontFamily: 'Nunito',
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF5D6B82),
              fontFamily: 'Nunito',
            ),
          ),
        ],
      ),
    );
  }
}
