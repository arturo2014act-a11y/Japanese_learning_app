import 'dart:async';
import 'package:flutter/material.dart';
import '../../../data/vocab_models.dart';
import '../../../services/tts_service.dart';
import 'vocab_practice_logic.dart';
import 'vocab_question.dart';
import 'vocab_results_screen.dart';

class VocabPracticeScreen extends StatefulWidget {
  final String lessonTitle;
  final List<VocabWord> words;

  const VocabPracticeScreen({
    super.key,
    required this.lessonTitle,
    required this.words,
  });

  @override
  State<VocabPracticeScreen> createState() => _VocabPracticeScreenState();
}

class _VocabPracticeScreenState extends State<VocabPracticeScreen> {
  late final VocabPracticeLogic _logic;
  Timer? _wrongFeedbackTimer;

  @override
  void initState() {
    super.initState();
    _logic = VocabPracticeLogic(words: widget.words);
  }

  @override
  void dispose() {
    _wrongFeedbackTimer?.cancel();
    TtsService.instance.detener();
    super.dispose();
  }

  void _onMultipleChoiceTap(int index) {
    if (_logic.isExerciseCompleted) return;
    final targetJapones = _logic.currentQuestion.multipleChoice?.targetWord.japones;
    setState(() {
      _logic.selectMultipleChoiceOption(index);
    });
    if (targetJapones != null) {
      TtsService.instance.hablar(targetJapones);
    }
  }

  void _onLeftWordTap(int index) {
    if (_logic.isExerciseCompleted) return;
    _wrongFeedbackTimer?.cancel();
    final leftWord = _logic.currentQuestion.matchPairs?.leftWords[index];
    final hasError = _logic.selectLeftWord(index);
    setState(() {});
    if (leftWord != null) {
      TtsService.instance.hablar(leftWord.japones);
    }
    if (hasError) _scheduleClearWrongMatch();
  }

  void _onRightWordTap(int index) {
    if (_logic.isExerciseCompleted) return;
    _wrongFeedbackTimer?.cancel();
    final hasError = _logic.selectRightWord(index);
    setState(() {});
    if (hasError) _scheduleClearWrongMatch();
  }

  void _scheduleClearWrongMatch() {
    _wrongFeedbackTimer = Timer(const Duration(milliseconds: 450), () {
      if (!mounted) return;
      setState(() {
        _logic.clearWrongMatch();
      });
    });
  }

  void _onContinue() {
    _wrongFeedbackTimer?.cancel();
    final finished = _logic.nextExercise();
    if (finished) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => VocabResultsScreen(
            lessonTitle: widget.lessonTitle,
            correctCount: _logic.correctCount,
            errorCount: _logic.errorCount,
          ),
        ),
      );
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = _logic.currentQuestion;

    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: [
              _buildTopBar(),
              const SizedBox(height: 24),
              Expanded(
                child: question.type == VocabExerciseType.multipleChoice
                    ? _buildMultipleChoiceBody(question.multipleChoice!)
                    : _buildMatchPairsBody(question.matchPairs!),
              ),
              const SizedBox(height: 16),
              _buildContinueButton(),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  // Barra superior con botón de cerrar, barra de progreso y contador
  Widget _buildTopBar() {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.close, size: 28, color: Color(0xFF4A4A4A)),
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
              minHeight: 12,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          '${_logic.completedCount}/${_logic.totalExercises}',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color(0xFF273B68),
            fontFamily: 'Nunito',
          ),
        ),
      ],
    );
  }

  // --- Ejercicio 1: Selección de cuatro opciones ---
  Widget _buildMultipleChoiceBody(VocabMultipleChoiceData data) {
    final answered = _logic.isExerciseCompleted;
    final selectedIndex = _logic.selectedOptionIndex;
    final isCorrect = selectedIndex == data.correctIndex;

    return Column(
      children: [
        const Text(
          '¿Cuál es su significado?',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF273B68),
            fontFamily: 'Nunito',
          ),
        ),
        const SizedBox(height: 20),

        // Recuadro blanco con borde naranja y la imagen de la palabra
        Expanded(
          flex: 5,
          child: Center(
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: const Color(0xFFF6B26B),
                    width: 4.5,
                  ),
                ),
                child: Image.network(
                  data.targetWord.imagenAsset,
                  fit: BoxFit.contain,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Color(0xFFF6B26B),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Text(
                        data.targetWord.espanol,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF273B68),
                          fontFamily: 'Nunito',
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Cuadrícula 2x2 de opciones en japonés
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: data.options.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 1.9,
          ),
          itemBuilder: (context, index) => _buildOptionButton(data, index),
        ),

        const SizedBox(height: 14),

        // Mensaje de retroalimentación tras responder
        SizedBox(
          height: 32,
          child: answered
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        isCorrect
                            ? '¡Correcto! ${data.targetWord.japones} (${data.targetWord.romaji}) — ${data.targetWord.espanol}'
                            : 'Respuesta correcta: ${data.targetWord.japones} (${data.targetWord.romaji}) — ${data.targetWord.espanol}',
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: isCorrect
                              ? const Color(0xFF2E7D32)
                              : const Color(0xFFC62828),
                          fontFamily: 'Nunito',
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: () =>
                          TtsService.instance.hablar(data.targetWord.japones),
                      child: const Icon(
                        Icons.volume_up_rounded,
                        size: 20,
                        color: Color(0xFF273B68),
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildOptionButton(VocabMultipleChoiceData data, int index) {
    final answered = _logic.isExerciseCompleted;
    final isSelected = _logic.selectedOptionIndex == index;
    final isCorrect = index == data.correctIndex;

    Color bgColor = Colors.white;
    Color textColor = const Color(0xFF273B68);
    Color borderColor = const Color(0xFFDCE2EC);

    if (answered) {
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

    return GestureDetector(
      onTap: answered ? null : () => _onMultipleChoiceTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: 1.8),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE0C4A4).withValues(alpha: 0.2),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              data.options[index].japones,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: textColor,
                fontFamily: 'RoundedMplus',
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- Ejercicio 2: Relacionar cinco pares ---
  Widget _buildMatchPairsBody(VocabMatchPairsData data) {
    return Column(
      children: [
        const Text(
          'Conecta con la correcta',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF273B68),
            fontFamily: 'Nunito',
          ),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: Column(
            children: List.generate(data.leftWords.length, (index) {
              final leftWord = data.leftWords[index];
              final rightWord = data.rightWords[index];

              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: index < data.leftWords.length - 1 ? 14 : 0,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildPairCard(
                          label: leftWord.japones,
                          fontFamily: 'RoundedMplus',
                          isMatched: _logic.isWordMatched(leftWord),
                          isSelected: _logic.selectedLeftIndex == index,
                          isWrong: _logic.wrongLeftIndex == index,
                          onTap: () => _onLeftWordTap(index),
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: _buildPairCard(
                          label: rightWord.espanol,
                          fontFamily: 'Nunito',
                          isMatched: _logic.isWordMatched(rightWord),
                          isSelected: _logic.selectedRightIndex == index,
                          isWrong: _logic.wrongRightIndex == index,
                          onTap: () => _onRightWordTap(index),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildPairCard({
    required String label,
    required String fontFamily,
    required bool isMatched,
    required bool isSelected,
    required bool isWrong,
    required VoidCallback onTap,
  }) {
    Color bgColor = Colors.white;
    Color borderColor = const Color(0xFFDCE2EC);
    Color textColor = const Color(0xFF273B68);
    double borderWidth = 1.8;

    if (isMatched) {
      bgColor = const Color(0xFFE8F5E9);
      borderColor = const Color(0xFF4CAF50);
      textColor = const Color(0xFF2E7D32);
      borderWidth = 2.0;
    } else if (isWrong) {
      bgColor = const Color(0xFFFFEBEE);
      borderColor = const Color(0xFFE53935);
      textColor = const Color(0xFFC62828);
      borderWidth = 2.2;
    } else if (isSelected) {
      bgColor = const Color(0xFFFFF3E0);
      borderColor = const Color(0xFFF6B26B);
      borderWidth = 2.5;
    }

    return GestureDetector(
      onTap: isMatched ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: borderWidth),
          boxShadow: isMatched
              ? []
              : [
                  BoxShadow(
                    color: const Color(0xFFE0C4A4).withValues(alpha: 0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: textColor,
                fontFamily: fontFamily,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContinueButton() {
    final enabled = _logic.isExerciseCompleted;

    return MaterialButton(
      minWidth: double.infinity,
      height: 54,
      color: enabled ? const Color(0xFF4CAF50) : const Color(0xFFB0BEC5),
      textColor: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      onPressed: enabled ? _onContinue : null,
      child: const Text(
        'Continuar',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          fontFamily: 'Nunito',
        ),
      ),
    );
  }
}
