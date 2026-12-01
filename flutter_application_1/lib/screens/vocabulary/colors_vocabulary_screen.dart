import 'package:flutter/material.dart';

// Modelo simple para cada palabra de animales
class PalabraColor {
  final String japones;
  final String romaji;
  final String espanol;
  final String imagenAsset;

  const PalabraColor({
    required this.japones,
    required this.romaji,
    required this.espanol,
    required this.imagenAsset,
  });
}

class ColorsVocabularyScreen extends StatelessWidget {
  const ColorsVocabularyScreen({super.key});

  // Lista de palabras de la lección de Colores
  final List<PalabraColor> palabras = const [
    PalabraColor(
      japones: 'あお',
      romaji: 'ao',
      espanol: 'Azul',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/colores/azul.png',
    ),
    PalabraColor(
      japones: 'むるさき',
      romaji: 'murusaki',
      espanol: 'Morado',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/colores/morado.png',
    ),
    PalabraColor(
      japones: 'ピンク',
      romaji: 'pinku',
      espanol: 'Rosa',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/colores/rosa.png',
    ),
    PalabraColor(
      japones: 'あか',
      romaji: 'aka',
      espanol: 'Rojo',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/colores/rojo.png',
    ),
    PalabraColor(
      japones: 'オレンジ',
      romaji: 'orenji',
      espanol: 'Naranja',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/colores/naranja.png',
    ),
    PalabraColor(
      japones: 'きいろ',
      romaji: 'kiiro',
      espanol: 'Amarillo',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/colores/amarillo.png',
    ),
    PalabraColor(
      japones: 'みどり',
      romaji: 'midori',
      espanol: 'Verde',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/colores/verde.png',
    ),
    PalabraColor(
      japones: 'ちゃいろ',
      romaji: 'chairo',
      espanol: 'Café',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/colores/cafe.png',
    ),
    PalabraColor(
      japones: 'しろ',
      romaji: 'shiro',
      espanol: 'Blanco',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/colores/blanco.png',
    ),
    PalabraColor(
      japones: 'くろ',
      romaji: 'kuro',
      espanol: 'Negro',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/colores/negro.png',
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
              'Colores',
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
            // Listado de palabras de animales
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
                    decoration:
                    BoxDecoration(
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
                        // Imagen del animal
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