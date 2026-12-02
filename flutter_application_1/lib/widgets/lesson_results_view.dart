import 'package:flutter/material.dart';

// Vista compartida para las pantallas de resultados (dos estados: >=90% y <=89%)
class LessonResultsView extends StatelessWidget {
  final String subtitle;
  final int correctCount;
  final int incorrectCount;
  final String tipMessage;

  const LessonResultsView({
    super.key,
    required this.subtitle,
    required this.correctCount,
    required this.incorrectCount,
    required this.tipMessage,
  });

  @override
  Widget build(BuildContext context) {
    final total = correctCount + incorrectCount;
    final percentage = total > 0 ? (correctCount / total * 100).round() : 0;

    // Solo dos estados de resultado: 90%-100% (Excelente) y <=89% (Buen trabajo)
    final bool isHighScore = percentage >= 90;
    final String title = isHighScore ? '¡Excelente!' : '¡Buen trabajo!';
    final String imageAsset =
        isHighScore ? 'assets/perfecto.png' : 'assets/excelente.png';

    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EC),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 32,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      const Spacer(),

                      // Imagen única según el rango de calificación
                      SizedBox(
                        height: 130,
                        child: Image.asset(
                          imageAsset,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Título del resultado
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF273B68),
                          fontFamily: 'Nunito',
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Subtítulo
                      Text(
                        subtitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Color(0xFF5D6B82),
                          fontFamily: 'Nunito',
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Círculo con el porcentaje
                      Container(
                        width: 145,
                        height: 145,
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
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF273B68),
                              fontFamily: 'Nunito',
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Tarjetas de respuestas correctas e incorrectas
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              icon: Icons.check_circle_outline,
                              iconColor: const Color(0xFF4CAF50),
                              count: correctCount,
                              label: 'Respuestas\ncorrectas',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard(
                              icon: Icons.cancel_outlined,
                              iconColor: const Color(0xFFE53935),
                              count: incorrectCount,
                              label: 'Respuestas\nincorrectas',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),

                      // Tarjeta de consejo
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF3CD),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.lightbulb_outline,
                              color: Color(0xFFFF9800),
                              size: 28,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                tipMessage,
                                style: const TextStyle(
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
                      const SizedBox(height: 16),

                      // Botón para regresar a la pantalla de lección
                      MaterialButton(
                        minWidth: double.infinity,
                        height: 54,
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
          },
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
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFDCE2EC)),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(height: 6),
          Text(
            '$count',
            style: const TextStyle(
              fontSize: 26,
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
              fontSize: 12,
              color: Color(0xFF5D6B82),
              fontFamily: 'Nunito',
            ),
          ),
        ],
      ),
    );
  }
}
