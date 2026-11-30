import 'package:flutter/material.dart';

// Modelo simple para cada frase de despedidas
class FraseDespedida {
  final String japones;
  final String romaji;
  final String espanol;

  const FraseDespedida({
    required this.japones,
    required this.romaji,
    required this.espanol,
  });
}

class FarewellsPhrasesScreen extends StatelessWidget {
  const FarewellsPhrasesScreen({super.key});

  // Lista de frases de la lección de Despedidas
  final List<FraseDespedida> frases = const [
    FraseDespedida(
      japones: 'さようなら',
      romaji: 'sayounara',
      espanol: 'Adiós',
    ),
    FraseDespedida(
      japones: 'またね',
      romaji: 'mata ne',
      espanol: 'Hasta luego',
    ),
    FraseDespedida(
      japones: 'じゃあまた',
      romaji: 'Jaa mata',
      espanol: 'Nos vemos',
    ),
    FraseDespedida(
      japones: 'おやすみなさい',
      romaji: 'oyasuminasai',
      espanol: 'Buenas noches',
    ),
    FraseDespedida(
      japones: 'またあした',
      romaji: 'mata ashita',
      espanol: 'Hasta mañana',
    ),
    FraseDespedida(
      japones: 'いってきます',
      romaji: 'ittekimasu',
      espanol: 'Ya me voy',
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
              'Despedidas',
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
