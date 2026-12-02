import 'package:flutter/material.dart';
import '../../data/vocab_data.dart';
import 'practice/vocab_practice_screen.dart';
import 'widgets/vocab_word_card.dart';

class AnimalsVocabularyScreen extends StatelessWidget {
  const AnimalsVocabularyScreen({super.key});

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
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const VocabPracticeScreen(
                        lessonTitle: 'Animales',
                        words: animalesVocabulario,
                      ),
                    ),
                  );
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
                itemCount: animalesVocabulario.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) =>
                    VocabWordCard(word: animalesVocabulario[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
