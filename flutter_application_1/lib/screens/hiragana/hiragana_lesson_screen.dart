import 'package:flutter/material.dart';
import '../../services/tts_service.dart';
import '../../data/hiragana_data.dart';
import '../kana/kana_practice_screen.dart';

// Modelo simple para cada caracter hiragana y su lectura
class CaracterHiragana {
  final String caracter;
  final String romaji;

  const CaracterHiragana(this.caracter, this.romaji);
}

class HiraganaLessonScreen extends StatelessWidget {
  const HiraganaLessonScreen({super.key});

  // lista con los caracteres de la cuadricula (null representa los espacios vacios)
  final List<CaracterHiragana?> caracteres = const [
    // Fila A
    CaracterHiragana('あ', 'a'),
    CaracterHiragana('い', 'i'),
    CaracterHiragana('う', 'u'),
    CaracterHiragana('え', 'e'),
    CaracterHiragana('お', 'o'),
    // Fila Ka
    CaracterHiragana('か', 'ka'),
    CaracterHiragana('き', 'ki'),
    CaracterHiragana('く', 'ku'),
    CaracterHiragana('け', 'ke'),
    CaracterHiragana('こ', 'ko'),
    // Fila Sa
    CaracterHiragana('さ', 'sa'),
    CaracterHiragana('し', 'shi'),
    CaracterHiragana('す', 'su'),
    CaracterHiragana('せ', 'se'),
    CaracterHiragana('そ', 'so'),
    // Fila Ta
    CaracterHiragana('た', 'ta'),
    CaracterHiragana('ち', 'chi'),
    CaracterHiragana('つ', 'tsu'),
    CaracterHiragana('て', 'te'),
    CaracterHiragana('と', 'to'),
    // Fila Na
    CaracterHiragana('な', 'na'),
    CaracterHiragana('に', 'ni'),
    CaracterHiragana('ぬ', 'nu'),
    CaracterHiragana('ね', 'ne'),
    CaracterHiragana('の', 'no'),
    // Fila Ha
    CaracterHiragana('は', 'ha'),
    CaracterHiragana('ひ', 'hi'),
    CaracterHiragana('ふ', 'fu'),
    CaracterHiragana('へ', 'he'),
    CaracterHiragana('ほ', 'ho'),
    // Fila Ma
    CaracterHiragana('ま', 'ma'),
    CaracterHiragana('み', 'mi'),
    CaracterHiragana('む', 'mu'),
    CaracterHiragana('め', 'me'),
    CaracterHiragana('も', 'mo'),
    // Fila Ya (con espacios vacios)
    CaracterHiragana('や', 'ya'),
    null,
    CaracterHiragana('ゆ', 'yu'),
    null,
    CaracterHiragana('よ', 'yo'),
    // Fila Ra
    CaracterHiragana('ら', 'ra'),
    CaracterHiragana('り', 'ri'),
    CaracterHiragana('る', 'ru'),
    CaracterHiragana('れ', 're'),
    CaracterHiragana('ろ', 'ro'),
    // Fila Wa y Wo
    CaracterHiragana('わ', 'wa'),
    null,
    null,
    null,
    CaracterHiragana('を', 'wo'),
    // Fila N
    CaracterHiragana('ん', 'n'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // fondo
      backgroundColor: const Color(0xFFFDF6EC),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),

            // titulo
            const Text(
              'Hiragana',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF273B68),
                fontFamily: 'Nunito',
              ),
            ),

            const SizedBox(height: 16),

            // boton Aprende los caracteres
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const KanaPracticeScreen(
                          chars: hiraganaChars,
                          words: hiraganaWords,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF383838),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Aprende los caracteres',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Nunito',
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // cuadricula de caracteres con scroll
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  itemCount: caracteres.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.72,
                  ),
                  itemBuilder: (context, index) {
                    final item = caracteres[index];

                    // si la celda es null, dejamos el espacio vacio
                    if (item == null) {
                      return const SizedBox.shrink();
                    }

                    // cuadro individual de cada caracter
                    return GestureDetector(
                      onTap: () => TtsService.instance.hablar(item.caracter),
                      child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color(0xFFF6C99B),
                          width: 1.5,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x10000000),
                            blurRadius: 2,
                            offset: Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // caracter en japones
                          Text(
                            item.caracter,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF273B68),
                              fontFamily: 'RoundedMplus',
                            ),
                          ),
                          const SizedBox(height: 2),
                          // texto debajo del caracter
                          Text(
                            item.romaji,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF5D6B82),
                              fontFamily: 'Nunito',
                            ),
                          ),
                        ],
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
    );
  }
}
