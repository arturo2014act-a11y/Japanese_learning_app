import 'package:flutter/material.dart';
import '../../data/kana_models.dart';
import 'kana_practice_logic.dart';
import 'kana_question.dart';
import 'kana_results_screen.dart';

class KanaPracticeScreen extends StatefulWidget {
  final List<KanaChar> chars;
  final List<PracticeWord> words;

  const KanaPracticeScreen({
    super.key,
    required this.chars,
    required this.words,
  });

  @override
  State<KanaPracticeScreen> createState() => _KanaPracticeScreenState();
}

class _KanaPracticeScreenState extends State<KanaPracticeScreen> {
  late final KanaPracticeLogic _logic;

  @override
  void initState() {
    super.initState();
    _logic = KanaPracticeLogic(
      chars: widget.chars,
      words: widget.words,
    );
  }

  void _onIntroConfirmed() {
    setState(() {
      _logic.confirmIntro();
    });
  }

  void _onAnswerSelected(int index) {
    if (_logic.answered) return;
    setState(() {
      _logic.selectAnswer(index);
    });
  }

  void _onContinue() {
    final finished = _logic.nextStep();
    if (finished) {
      _goToResults();
    } else {
      setState(() {});
    }
  }

  void _goToResults() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => KanaResultsScreen(
          totalQuestions: _logic.totalQuestions,
          correctCount: _logic.correctCount,
        ),
      ),
    );
  }

  void _exitPractice() => Navigator.pop(context);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EC),
      body: SafeArea(
        child: _logic.step == PracticeStep.introCard
            ? _buildIntroCard()
            : _buildExercise(),
      ),
    );
  }

  // tarjeta cuando sale un nuevo kana con el botón de entendido
  Widget _buildIntroCard() {
    final char = _logic.introChar!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Barra superior
          _buildTopBar(),
          const SizedBox(height: 40),

          const Text(
            '¡Nuevo carácter!',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Color(0xFF273B68),
            ),
          ),
          const SizedBox(height: 32),

          // el kana nuevo
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              color: const Color(0xFFD64F7A),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Center(
              child: Text(
                char.kana,
                style: const TextStyle(
                  fontSize: 90,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),

          // texto en romaji
          Text(
            char.romaji.toUpperCase(),
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF273B68),
            ),
          ),
          const SizedBox(height: 10),

          // texto de como se pronuncia
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFDCE2EC)),
            ),
            child: Text(
              char.pronunciation,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF5D6B82),
              ),
            ),
          ),

          const Spacer(),

          // boton de entendido
          MaterialButton(
            minWidth: double.infinity,
            height: 56,
            color: const Color(0xFF4CAF50),
            textColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            onPressed: _onIntroConfirmed,
            child: const Text(
              '¡Entendido!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  // ventana para los ejercicios
  Widget _buildExercise() {
    final question = _logic.currentQuestion;
    if (question == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: [
          // barra de progreso y botón de salir
          _buildTopBar(),
          const SizedBox(height: 32),

          // texto de pregunta
          Text(
            question.questionText,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF273B68),
            ),
          ),
          const SizedBox(height: 28),

          // cuadro naranja con kana (solo tipo 1)
          if (question.type == 1 && question.displayKana != null) ...[
            _buildKanaDisplay(question.displayKana!),
            const SizedBox(height: 32),
          ],

          if (question.type == 2) const SizedBox(height: 8),

          // cuadricula de respuestas
          _buildAnswerGrid(question),

          const Spacer(),

          // boton para continuar (solo activo cuando responde)
          MaterialButton(
            minWidth: double.infinity,
            height: 56,
            color: _logic.answered
                ? const Color(0xFF4CAF50)
                : const Color(0xFFB0BEC5),
            textColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            onPressed: _logic.answered ? _onContinue : null,
            child: const Text(
              'Continuar',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  // barra de progreso con boton de salir y contador
  Widget _buildTopBar() {
    return Row(
      children: [
        GestureDetector(
          onTap: _exitPractice,
          child: const Icon(Icons.close, size: 26, color: Color(0xFF273B68)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: _logic.progress,
              backgroundColor: const Color(0xFFDCE2EC),
              valueColor:
                  const AlwaysStoppedAnimation<Color>(Color(0xFF4CAF50)),
              minHeight: 10,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          '${_logic.answeredCount}/${_logic.totalQuestions}',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color(0xFF273B68),
          ),
        ),
      ],
    );
  }

  // recuadro naranja que muestra el kana
  Widget _buildKanaDisplay(String kana) {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        color: const Color(0xFFFF9800),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(
          kana,
          style: const TextStyle(
            fontSize: 85,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // cuadricula de las respuestas 2x2
  Widget _buildAnswerGrid(KanaQuestion question) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.1,
      ),
      itemBuilder: (context, index) => _buildOptionButton(question, index),
    );
  }

  // boton de opcion con animacion de color
  Widget _buildOptionButton(KanaQuestion question, int index) {
    final isSelected = _logic.selectedIndex == index;
    final isCorrect = index == question.correctIndex;

    Color bgColor = Colors.white;
    Color textColor = const Color(0xFF273B68);
    Color borderColor = const Color(0xFFDCE2EC);

    if (_logic.answered) {
      if (isCorrect) {
        bgColor = const Color(0xFF4CAF50);
        textColor = Colors.white;
        borderColor = const Color(0xFF4CAF50);
      } else if (isSelected) {
        bgColor = const Color(0xFFE53935);
        textColor = Colors.white;
        borderColor = const Color(0xFFE53935);
      }
    }

    // fuente mas grande para palabras en kana (tipo 2)
    final fontSize = question.type == 2 ? 26.0 : 18.0;

    return GestureDetector(
      onTap: _logic.answered ? null : () => _onAnswerSelected(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Center(
          child: Text(
            question.options[index],
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}
