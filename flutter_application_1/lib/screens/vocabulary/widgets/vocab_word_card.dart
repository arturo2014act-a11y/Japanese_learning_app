import 'package:flutter/material.dart';
import '../../../data/vocab_models.dart';
import '../../../services/tts_service.dart';

// Tarjeta reutilizable de vocabulario con el diseño original y pronunciación TTS al tocarla
class VocabWordCard extends StatelessWidget {
  final VocabWord word;

  const VocabWordCard({
    super.key,
    required this.word,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => TtsService.instance.hablar(word.japones),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: const Color(0xFFF6C99B),
            width: 1.8,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE0C4A4).withValues(alpha: 0.35),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Textos: japonés, romaji y español
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    word.japones,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF273B68),
                      fontFamily: 'RoundedMplus',
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    word.romaji,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF5D6B82),
                      fontFamily: 'Nunito',
                    ),
                  ),
                  Text(
                    word.espanol,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF5D6B82),
                      fontFamily: 'Nunito',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Imagen representativa de la palabra
            SizedBox(
              width: 78,
              height: 64,
              child: Image.network(
                word.imagenAsset,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
