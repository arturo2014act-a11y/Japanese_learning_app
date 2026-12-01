import 'package:flutter/material.dart';

// Modelo simple para cada palabra de animales
class PalabraAnimal {
  final String japones;
  final String romaji;
  final String espanol;
  final String imagenAsset;

  const PalabraAnimal({
    required this.japones,
    required this.romaji,
    required this.espanol,
    required this.imagenAsset,
  });
}

class AnimalsVocabularyScreen extends StatelessWidget {
  const AnimalsVocabularyScreen({super.key});

  // Lista de palabras de la lección de Animales
  final List<PalabraAnimal> palabras = const [
    PalabraAnimal(
      japones: 'くも',
      romaji: 'kumo',
      espanol: 'Araña',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/animales/araña.png',
    ),
    PalabraAnimal(
      japones: 'うま',
      romaji: 'uma',
      espanol: 'Caballo',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/animales/caballo.png',
    ),
    PalabraAnimal(
      japones: 'わに',
      romaji: 'wani',
      espanol: 'Cocodrilo',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/animales/cocodrilo.png',
    ),
    PalabraAnimal(
      japones: 'うさぎ',
      romaji: 'usagi',
      espanol: 'Conejo',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/animales/conejo.png',
    ),
    PalabraAnimal(
      japones: 'ねこ',
      romaji: 'neko',
      espanol: 'Gato',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/animales/gato.png',
    ),
    PalabraAnimal(
      japones: 'ハムスタ',
      romaji: 'hamusuta',
      espanol: 'Hamster',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/animales/hamster.png',
    ),
    PalabraAnimal(
      japones: 'いぬ',
      romaji: 'inu',
      espanol: 'Perro',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/animales/perro.png',
    ),
    PalabraAnimal(
      japones: 'ペンギン',
      romaji: 'pengin',
      espanol: 'Pinguino',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/animales/pinguino.png',
    ),
    PalabraAnimal(
      japones: 'にわとり',
      romaji: 'niwatori',
      espanol: 'Pollo',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/animales/pollo.png',
    ),
    PalabraAnimal(
      japones: 'がま',
      romaji: 'gama',
      espanol: 'Sapo',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/animales/sapo.png',
    ),
    PalabraAnimal(
      japones: 'へび',
      romaji: 'hebi',
      espanol: 'Serpiente',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/animales/serpiente.png',
    ),
    PalabraAnimal(
      japones: 'うし',
      romaji: 'ushi',
      espanol: 'Vaca',
      imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/Vocab-assets/imagenes%20app%20japones/animales/vaca.png',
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
              'Animales',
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
