import 'package:flutter/material.dart';
import '../../../data/phrase_models.dart';
import '../../../services/tts_service.dart';

// Tarjeta reutilizable para mostrar una frase en las pantallas de lección
class PhraseCard extends StatelessWidget {
  final BasicPhrase phrase;

  const PhraseCard({
    super.key,
    required this.phrase,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => TtsService.instance.hablar(phrase.japones),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: const Color(0xFFF6C99B),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE0C4A4).withValues(alpha: 0.25),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    phrase.japones,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF273B68),
                      fontFamily: 'RoundedMplus1c',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    phrase.romaji,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF5D6B82),
                      fontFamily: 'Nunito',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    phrase.espanol,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF273B68),
                      fontFamily: 'Nunito',
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.volume_up_rounded,
              color: Color(0xFFF5A623),
              size: 26,
            ),
          ],
        ),
      ),
    );
  }
}
