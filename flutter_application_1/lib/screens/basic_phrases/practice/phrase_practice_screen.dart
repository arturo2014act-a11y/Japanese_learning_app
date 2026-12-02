import 'dart:math';
import 'package:flutter/material.dart';
import '../../../data/phrase_data.dart';
import '../../../data/phrase_models.dart';
import '../../../services/tts_service.dart';
import '../widgets/phrase_answer_option.dart';
import 'phrase_results_screen.dart';

// Tipos de ejercicio:
// 1 = Reconocimiento directo (Japonés -> Español)
// 2 = Reconocimiento inverso (Español -> Japonés)
// 3 = Respuesta contextual (Situación -> Respuesta apropiada en japonés)
enum _PhraseExerciseType { jpToEs, esToJp, contextual }

class _GeneratedQuestion {
  final _PhraseExerciseType type;
  final String promptTitle;
  final String mainText;
  final String? subText;
  final String? extraTranslation;
  final List<String> optionPrimary;
  final List<String?> optionSecondary;
  final int correctIndex;
  final String feedbackCorrect;
  final String? feedbackExplanation;

  const _GeneratedQuestion({
    required this.type,
    required this.promptTitle,
    required this.mainText,
    this.subText,
    this.extraTranslation,
    required this.optionPrimary,
    required this.optionSecondary,
    required this.correctIndex,
    required this.feedbackCorrect,
    this.feedbackExplanation,
  });
}

class PhrasePracticeScreen extends StatefulWidget {
  final String categoria;

  const PhrasePracticeScreen({
    super.key,
    required this.categoria,
  });

  @override
  State<PhrasePracticeScreen> createState() => _PhrasePracticeScreenState();
}

class _PhrasePracticeScreenState extends State<PhrasePracticeScreen> {
  final _random = Random();
  late final List<_GeneratedQuestion> _questions;
  int _currentIndex = 0;
  int _correctCount = 0;
  int? _selectedIndex;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _questions = _buildSessionQuestions();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _speakQuestionIfJapanese();
    });
  }

  @override
  void dispose() {
    TtsService.instance.detener();
    super.dispose();
  }

  void _speakQuestionIfJapanese() {
    final q = _questions[_currentIndex];
    if (q.type != _PhraseExerciseType.esToJp) {
      TtsService.instance.hablar(q.mainText);
    }
  }

  List<_GeneratedQuestion> _buildSessionQuestions() {
    final categoryPhrases = getPhrasesByCategory(widget.categoria);
    final sourcePhrases = categoryPhrases.isNotEmpty ? categoryPhrases : allBasicPhrases;
    final List<_GeneratedQuestion> list = [];

    // 1. Generar ejercicios de reconocimiento (JP->ES y ES->JP)
    final shuffled = List<BasicPhrase>.from(sourcePhrases)..shuffle(_random);
    for (int i = 0; i < min(6, shuffled.length); i++) {
      final target = shuffled[i];
      final distractors = allBasicPhrases
          .where((p) => p.japones != target.japones && p.espanol != target.espanol)
          .toList()
        ..shuffle(_random);

      final options = [target, ...distractors.take(3)]..shuffle(_random);
      final correctIdx = options.indexOf(target);

      if (i % 2 == 0) {
        // Japonés -> Español
        list.add(_GeneratedQuestion(
          type: _PhraseExerciseType.jpToEs,
          promptTitle: '¿Qué significa esta frase?',
          mainText: target.japones,
          subText: target.romaji,
          optionPrimary: options.map((o) => o.espanol).toList(),
          optionSecondary: List.filled(4, null),
          correctIndex: correctIdx,
          feedbackCorrect: target.espanol,
        ));
      } else {
        // Español -> Japonés (inverso)
        list.add(_GeneratedQuestion(
          type: _PhraseExerciseType.esToJp,
          promptTitle: '¿Cómo se dice en japonés?',
          mainText: target.espanol,
          optionPrimary: options.map((o) => o.japones).toList(),
          optionSecondary: options.map((o) => o.romaji).toList(),
          correctIndex: correctIdx,
          feedbackCorrect: '${target.japones} (${target.romaji})',
        ));
      }
    }

    // 2. Agregar ejercicios de respuesta contextual
    final catContextual = contextualQuestions
        .where((q) => q.categoria == widget.categoria)
        .toList();
    final contextualPool = catContextual.isNotEmpty ? catContextual : contextualQuestions;

    for (final cq in contextualPool.take(2)) {
      final distractors = allBasicPhrases
          .where((p) =>
              p.japones != cq.respuestaCorrecta.japones &&
              p.espanol != cq.respuestaCorrecta.espanol)
          .toList()
        ..shuffle(_random);

      final options = [cq.respuestaCorrecta, ...distractors.take(3)]..shuffle(_random);
      final correctIdx = options.indexOf(cq.respuestaCorrecta);

      list.add(_GeneratedQuestion(
        type: _PhraseExerciseType.contextual,
        promptTitle: '¿Cuál sería la respuesta más apropiada?',
        mainText: cq.preguntaJapones,
        subText: cq.preguntaRomaji,
        extraTranslation: cq.preguntaEspanol,
        optionPrimary: options.map((o) => o.japones).toList(),
        optionSecondary: options.map((o) => '${o.romaji} — ${o.espanol}').toList(),
        correctIndex: correctIdx,
        feedbackCorrect:
            '${cq.respuestaCorrecta.japones} (${cq.respuestaCorrecta.espanol})',
        feedbackExplanation: cq.explicacion,
      ));
    }

    list.shuffle(_random);
    return list;
  }

  void _selectOption(int index) {
    if (_answered) return;
    final q = _questions[_currentIndex];
    setState(() {
      _selectedIndex = index;
      _answered = true;
      if (index == q.correctIndex) {
        _correctCount++;
      }
    });
    // En ejercicios donde la respuesta es en japonés, pronuncia la frase correcta
    if (q.type != _PhraseExerciseType.jpToEs) {
      TtsService.instance.hablar(q.optionPrimary[q.correctIndex]);
    }
  }

  void _nextQuestion() {
    if (_currentIndex + 1 >= _questions.length) {
      TtsService.instance.detener();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => PhraseResultsScreen(
            categoria: widget.categoria,
            totalQuestions: _questions.length,
            correctCount: _correctCount,
          ),
        ),
      );
      return;
    }

    setState(() {
      _currentIndex++;
      _selectedIndex = null;
      _answered = false;
    });
    _speakQuestionIfJapanese();
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: [
              // Barra superior con botón de cerrar y progreso
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Color(0xFF273B68)),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 10,
                        backgroundColor: const Color(0xFFE5DDD0),
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFF5A623)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${_currentIndex + 1}/${_questions.length}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF273B68),
                      fontFamily: 'Nunito',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Título de la pregunta
              Text(
                q.promptTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF273B68),
                  fontFamily: 'Nunito',
                ),
              ),

              const SizedBox(height: 16),

              // Tarjeta de la frase o situación
              GestureDetector(
                onTap: q.type != _PhraseExerciseType.esToJp
                    ? () => TtsService.instance.hablar(q.mainText)
                    : null,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFF6C99B), width: 2.2),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (q.type != _PhraseExerciseType.esToJp)
                        const Positioned(
                          top: 0,
                          right: 0,
                          child: Icon(
                            Icons.volume_up_rounded,
                            size: 22,
                            color: Color(0xFF273B68),
                          ),
                        ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal:
                              q.type != _PhraseExerciseType.esToJp ? 26 : 0,
                        ),
                        child: Column(
                          children: [
                            Text(
                              q.mainText,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF273B68),
                                fontFamily: 'RoundedMplus1c',
                              ),
                            ),
                            if (q.subText != null) ...[
                              const SizedBox(height: 6),
                              Text(
                                q.subText!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Color(0xFF5D6B82),
                                  fontFamily: 'Nunito',
                                ),
                              ),
                            ],
                            if (q.extraTranslation != null) ...[
                              const SizedBox(height: 8),
                              Text(
                                q.extraTranslation!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF273B68),
                                  fontFamily: 'Nunito',
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Opciones de respuesta
              Expanded(
                child: ListView.builder(
                  itemCount: q.optionPrimary.length,
                  itemBuilder: (context, i) {
                    return PhraseAnswerOption(
                      primaryText: q.optionPrimary[i],
                      secondaryText: q.optionSecondary[i],
                      answered: _answered,
                      isCorrect: i == q.correctIndex,
                      isSelected: i == _selectedIndex,
                      onTap: () => _selectOption(i),
                    );
                  },
                ),
              ),

              // Retroalimentación si respondió incorrectamente
              if (_answered && _selectedIndex != q.correctIndex)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEBEE),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE53935)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Respuesta correcta: ${q.feedbackCorrect}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFC62828),
                                fontFamily: 'Nunito',
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              final japaneseText =
                                  q.type == _PhraseExerciseType.jpToEs
                                      ? q.mainText
                                      : q.optionPrimary[q.correctIndex];
                              TtsService.instance.hablar(japaneseText);
                            },
                            child: const Icon(
                              Icons.volume_up_rounded,
                              size: 20,
                              color: Color(0xFFC62828),
                            ),
                          ),
                        ],
                      ),
                      if (q.feedbackExplanation != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          q.feedbackExplanation!,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF5D6B82),
                            fontFamily: 'Nunito',
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

              // Botón Siguiente
              if (_answered)
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _nextQuestion,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF383838),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      _currentIndex + 1 >= _questions.length
                          ? 'Ver resultados'
                          : 'Siguiente',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Nunito',
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
