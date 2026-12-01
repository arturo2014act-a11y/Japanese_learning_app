import 'package:flutter/material.dart';

// Modelo simple para cada palabra de números
class PalabraNumero {
  final String japones;
  final String romaji;
  final String espanol;
  final String imagenAsset;

  const PalabraNumero({
    required this.japones,
    required this.romaji,
    required this.espanol,
    required this.imagenAsset,
  });
}

class NumbersVocabularyScreen extends StatelessWidget {
  const NumbersVocabularyScreen({super.key});

  // Lista de palabras de la lección de Números
  final List<PalabraNumero> palabras = const [
    PalabraNumero(
      japones: 'いち',
      romaji: 'ichi',
      espanol: 'Uno',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/numeros/uno.png',
    ),
    PalabraNumero(
      japones: 'に',
      romaji: 'ni',
      espanol: 'Dos',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/numeros/dos.png',
    ),
    PalabraNumero(
      japones: 'さん',
      romaji: 'san',
      espanol: 'Tres',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/numeros/tres.png',
    ),
    PalabraNumero(
      japones: 'よん',
      romaji: 'yon',
      espanol: 'Cuatro',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/numeros/cuatro.png',
    ),
    PalabraNumero(
      japones: 'ご',
      romaji: 'go',
      espanol: 'Cinco',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/numeros/cinco.png',
    ),
    PalabraNumero(
      japones: 'ろく',
      romaji: 'roku',
      espanol: 'Seis',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/numeros/seis.png',
    ),
    PalabraNumero(
      japones: 'なな',
      romaji: 'nana',
      espanol: 'Siete',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/numeros/siete.png',
    ),
    PalabraNumero(
      japones: 'はち',
      romaji: 'hachi',
      espanol: 'Ocho',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/numeros/ocho.png',
    ),
    PalabraNumero(
      japones: 'きゅう',
      romaji: 'kyuu',
      espanol: 'Nueve',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/numeros/nueve.png',
    ),
    PalabraNumero(
      japones: 'じゅう',
      romaji: 'juu',
      espanol: 'Diez',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/numeros/dies.png',
    ),
    PalabraNumero(
      japones: 'ひゃく',
      romaji: 'hyaku',
      espanol: 'Cien',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/numeros/cien.png',
    ),
    PalabraNumero(
      japones: 'せん',
      romaji: 'sen',
      espanol: 'Mil',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/numeros/mil.png',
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
              'Números',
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

            // Listado de palabras de números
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
                        // Imagen del número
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
