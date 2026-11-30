import 'package:flutter/material.dart';

// Modelo simple para cada frase de hora
class FraseHora {
  final String japones;
  final String romaji;
  final String espanol;

  const FraseHora({
    required this.japones,
    required this.romaji,
    required this.espanol,
  });
}

class TimePhrasesScreen extends StatelessWidget {
  const TimePhrasesScreen({super.key});

  // Lista de frases de la lección de Hora
  final List<FraseHora> frases = const [
    FraseHora(
      japones: 'いまなんじですか',
      romaji: 'ima nanji desu ka',
      espanol: '¿Qué hora es?',
    ),
    FraseHora(
      japones: 'なんじですか',
      romaji: 'nanji desu ka',
      espanol: '¿A qué hora?',
    ),
    FraseHora(
      japones: 'いちじです',
      romaji: 'ichi ji desu',
      espanol: 'Es la una',
    ),
    FraseHora(
      japones: 'ごじはんです',
      romaji: 'go ji wa ndesu',
      espanol: 'Son las cinco',
    ),
    FraseHora(
      japones: 'ごぜん',
      romaji: 'go zen',
      espanol: 'Es la mañana',
    ),
    FraseHora(
      japones: 'ごご',
      romaji: 'go go',
      espanol: 'Es la tarde',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      backgroundColor: const Color(0xFFFDF6EC),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),

            // Título de la pantalla
            const Text(
              'Presentación',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF273B68),
                fontFamily: 'Nunito',
              ),
            ),

            const SizedBox(height: 16),

            // Botón superior "Practicar"
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: MaterialButton(
                minWidth: double.infinity,
                height: 52,
                color: const Color(0xFF383838),
                textColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                onPressed: () {
                  // Sin función por el momento
                },
                child: const Text(
                  'Practicar',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Nunito',
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Listado de frases
            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                itemCount: frases.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final frase = frases[index];

                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          frase.japones,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF273B68),
                            fontFamily: 'RoundedMplus',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          frase.romaji,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF5D6B82),
                            fontFamily: 'Nunito',
                          ),
                        ),
                        Text(
                          frase.espanol,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF5D6B82),
                            fontFamily: 'Nunito',
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
