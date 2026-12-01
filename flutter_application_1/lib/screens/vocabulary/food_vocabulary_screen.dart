import 'package:flutter/material.dart';

// Esta parte es como un modelo de como sera la palabra de la comida con sus caracteristicas
class PalabraComida {
  final String japones;
  final String romaji;
  final String espanol;
  final String imagenAsset;

  const PalabraComida({
    required this.japones,
    required this.romaji,
    required this.espanol,
    required this.imagenAsset,
  });
}

class FoodVocabularyScreen extends StatelessWidget {
  const FoodVocabularyScreen({super.key});

  // Lista de palabras de la lección de Comida
  final List<PalabraComida> palabras = const [
    PalabraComida(
      japones: 'ごはん',
      romaji: 'gohan',
      espanol: 'Arroz',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/comida/arroz.png',
    ),
    PalabraComida(
      japones: 'べんと',
      romaji: 'bento',
      espanol: 'Bento',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/comida/bento.png',
    ),
    PalabraComida(
      japones: 'ケーキ',
      romaji: 'keeki',
      espanol: 'Pastel',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/comida/cake.png',
    ),
    PalabraComida(
      japones: 'にく',
      romaji: 'niku',
      espanol: 'Carne',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/comida/carne.png',
    ),
    PalabraComida(
      japones: 'カレー',
      romaji: 'karee',
      espanol: 'Curry',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/comida/curry.png',
    ),
    PalabraComida(
      japones: 'ピザ',
      romaji: 'piza',
      espanol: 'Pizza',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/comida/pizza.png',
    ),
    PalabraComida(
      japones: 'サンドイッチ',
      romaji: 'sandoicchi',
      espanol: 'Sandwich',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/comida/sandwich.png',
    ),
    PalabraComida(
      japones: 'パスタ',
      romaji: 'pasuta',
      espanol: 'Pasta',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/comida/pasta.png',
    ),
    PalabraComida(
      japones: 'タコス',
      romaji: 'takosu',
      espanol: 'Tacos',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/comida/tacos.png',
    ),
    PalabraComida(
      japones: 'プリン',
      romaji: 'purin',
      espanol: 'Pudin',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/comida/sweets_purin_normal.png',
    ),
    PalabraComida(
      japones: 'サラダ',
      romaji: 'sarada',
      espanol: 'Ensalada',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/comida/ensalada.png',
    ),
    PalabraComida(
      japones: 'たまごやき',
      romaji: 'tamagoyaki',
      espanol: 'Omellete',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/comida/omellet.png',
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
              'Comida',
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

            // Listado de palabras de comida
            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                itemCount: palabras.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final palabra = palabras[index];

                  return Container(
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
                                palabra.japones,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF273B68),
                                  fontFamily: 'RoundedMplus',
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                palabra.romaji,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF5D6B82),
                                  fontFamily: 'Nunito',
                                ),
                              ),
                              Text(
                                palabra.espanol,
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
                        // Imagen de la comida
                        SizedBox(
                          width: 78,
                          height: 64,
                          child: Image.network(
                            palabra.imagenAsset,
                            fit: BoxFit.contain,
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
