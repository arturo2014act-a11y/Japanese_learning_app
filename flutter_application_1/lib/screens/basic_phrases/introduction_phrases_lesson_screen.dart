import 'package:flutter/material.dart';
import '../../data/phrase_data.dart';
import '../../widgets/phrases/phrase_card.dart';
import 'phrase_practice_screen.dart';

class IntroductionPhrasesScreen extends StatelessWidget {
  const IntroductionPhrasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final frases = getPhrasesByCategory('Presentación');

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
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PhrasePracticeScreen(categoria: 'Presentación'),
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

            // Listado de frases
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                itemCount: frases.length,
                itemBuilder: (context, index) => PhraseCard(phrase: frases[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
