import 'package:flutter/material.dart';
import 'farewells_phrases_screen.dart';
import 'greetings_phrases_screen.dart';
import 'introduction_phrases_lesson_screen.dart';
import 'time_phrases_lesson_screen.dart';
import 'description_phrases_lesson_screen.dart';
import 'question_phrases_lesson_screen.dart';

// URL base del bucket en Supabase
const String _supabaseImagesBaseUrl =
    'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets';

// Modelo para cada tema de frases basicas
class TemaFrases {
  final String titulo;
  final String imagenUrl;

  const TemaFrases({
    required this.titulo,
    required this.imagenUrl,
  });
}

class BasicPhrasesLessonScreen extends StatelessWidget {
  const BasicPhrasesLessonScreen({super.key});

  // Lista con los 6 temas respetando el orden exacto de la pantalla
  final List<TemaFrases> temas = const [
    TemaFrases(
      titulo: 'Saludos',
      imagenUrl: '$_supabaseImagesBaseUrl/saludos_bas.png',
    ),
    TemaFrases(
      titulo: 'Despedidas',
      imagenUrl: '$_supabaseImagesBaseUrl/despedida_bas.png',
    ),
    TemaFrases(
      titulo: 'Presentación',
      imagenUrl: '$_supabaseImagesBaseUrl/presentacion_bas.png',
    ),
    TemaFrases(
      titulo: 'Hora',
      imagenUrl: '$_supabaseImagesBaseUrl/hora_bas.png',
    ),
    TemaFrases(
      titulo: 'Describir',
      imagenUrl: '$_supabaseImagesBaseUrl/describir_bas.png',
    ),
    TemaFrases(
      titulo: 'Preguntar',
      imagenUrl: '$_supabaseImagesBaseUrl/preguntar_bas.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EC),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Titulo principal
            const Text(
              'Frases Básicas',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF273B68),
                fontFamily: 'Nunito',
              ),
            ),
            const SizedBox(height: 6),

            // Subtitulo de seleccion
            const Text(
              'Selecciona Lección',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF273B68),
                fontFamily: 'Nunito',
              ),
            ),
            const SizedBox(height: 8),

            // Breve descripcion debajo del subtitulo
            const Text(
              'Explora expresiones para comunicarte en japonés.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF5D6B82),
                fontFamily: 'Nunito',
              ),
            ),

            const SizedBox(height: 20),

            // Cuadricula con las tarjetas de cada leccion
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: temas.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 18,
                    mainAxisSpacing: 18,
                    childAspectRatio: 0.88,
                  ),
                  itemBuilder: (context, index) {
                    final tema = temas[index];

                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFFF6C99B),
                          width: 2.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFE0C4A4).withValues(alpha: 0.35),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () {
                          // Accion de la leccion para mas adelante
                          if (tema.titulo == 'Saludos') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const GreetingsPhrasesScreen(),
                              ),
                            );
                          } else if (tema.titulo == 'Despedidas') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const FarewellsPhrasesScreen(),
                              ),
                            );
                          } else if (tema.titulo == 'Presentación') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const IntroductionPhrasesScreen(),
                              ),
                            );
                          } else if (tema.titulo == 'Hora') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const TimePhrasesScreen(),
                              ),
                            );
                          } else if (tema.titulo == 'Describir') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const DescriptionPhrasesScreen(),
                              ),
                            );
                          } else if (tema.titulo == 'Preguntar') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const QuestionPhrasesScreen(),
                              ),
                            );
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 10.0),
                          child: Column(
                            children: [
                              // Titulo del tema arriba
                              Text(
                                tema.titulo,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF273B68),
                                  fontFamily: 'Nunito',
                                ),
                              ),
                              const SizedBox(height: 8),
                              // Imagen alusiva centrada abajo desde Supabase
                              Expanded(
                                child: Image.network(
                                  tema.imagenUrl,
                                  fit: BoxFit.contain,
                                  loadingBuilder: (context, child, loadingProgress) {
                                    if (loadingProgress == null) return child;
                                    return const Center(
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Color(0xFFF6C99B),
                                      ),
                                    );
                                  },
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.broken_image_outlined,
                                      color: Color(0xFF5D6B82),
                                      size: 36,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),

      // Barra inferior de navegacion
      bottomNavigationBar: Container(
        height: 64,
        decoration: const BoxDecoration(
          color: Color(0xFFF3ECE0),
          border: Border(
            top: BorderSide(
              color: Color(0xFFE5DDD0),
              width: 1,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home, size: 30, color: Color(0xFF273B68)),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            IconButton(
              icon: const Icon(Icons.menu_book, size: 28, color: Color(0xFF273B68)),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.bar_chart, size: 30, color: Color(0xFF273B68)),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.person, size: 28, color: Color(0xFF273B68)),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
