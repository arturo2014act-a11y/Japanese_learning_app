import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/data/vocab_data.dart';
import 'package:flutter_application_1/screens/vocabulary/practice/vocab_practice_logic.dart';
import 'package:flutter_application_1/screens/vocabulary/practice/vocab_question.dart';

void main() {
  group('VocabData', () {
    test('contiene las seis categorías con todas las palabras originales', () {
      expect(comidaVocabulario.length, 12);
      expect(animalesVocabulario.length, 12);
      expect(coloresVocabulario.length, 10);
      expect(objetosVocabulario.length, 10);
      expect(familiaVocabulario.length, 10);
      expect(numerosVocabulario.length, 12);
    });
  });

  group('VocabPracticeLogic', () {
    test('genera una sesión con ejercicios de 4 opciones y de 5 pares', () {
      final logic = VocabPracticeLogic(
        words: animalesVocabulario,
        random: Random(42),
      );

      expect(logic.totalExercises, VocabPracticeLogic.defaultSessionLength);

      int multipleChoiceCount = 0;
      int matchPairsCount = 0;

      for (int step = 0; step < logic.totalExercises; step++) {
        final q = logic.currentQuestion;
        if (q.type == VocabExerciseType.multipleChoice) {
          multipleChoiceCount++;
          final mc = q.multipleChoice!;
          expect(mc.options.length, 4);
          expect(
            mc.options.map((w) => w.japones).toSet().length,
            4,
          );
          expect(
            mc.options[mc.correctIndex].japones,
            mc.targetWord.japones,
          );
          logic.selectMultipleChoiceOption(mc.correctIndex);
        } else {
          matchPairsCount++;
          final mp = q.matchPairs!;
          expect(mp.leftWords.length, 5);
          expect(mp.rightWords.length, 5);
          expect(
            mp.leftWords.map((w) => w.japones).toSet(),
            mp.rightWords.map((w) => w.japones).toSet(),
          );
          for (int i = 0; i < mp.leftWords.length; i++) {
            final rightIndex = mp.rightWords
                .indexWhere((w) => w.japones == mp.leftWords[i].japones);
            logic.selectLeftWord(i);
            logic.selectRightWord(rightIndex);
          }
        }
        expect(logic.isExerciseCompleted, isTrue);
        final finished = logic.nextExercise();
        expect(finished, step == logic.totalExercises - 1);
      }

      expect(multipleChoiceCount, 6);
      expect(matchPairsCount, 2);
      expect(logic.correctCount, 6 + 2 * 5);
      expect(logic.errorCount, 0);
    });

    test('cuenta errores correctamente y evita emparejar dos veces', () {
      final logic = VocabPracticeLogic(
        words: coloresVocabulario,
        random: Random(7),
      );

      // Avanzar hasta el primer ejercicio de pares (índice 2)
      while (logic.currentQuestion.type != VocabExerciseType.matchPairs) {
        final mc = logic.currentQuestion.multipleChoice!;
        final wrongIdx = (mc.correctIndex + 1) % 4;
        logic.selectMultipleChoiceOption(wrongIdx);
        logic.nextExercise();
      }

      expect(logic.errorCount, 2);
      final mp = logic.currentQuestion.matchPairs!;

      // Intentar un par incorrecto primero
      final wrongRight = mp.rightWords
          .indexWhere((w) => w.japones != mp.leftWords[0].japones);
      final hadError = logic.selectLeftWord(0) || logic.selectRightWord(wrongRight);
      expect(hadError, isTrue);
      expect(logic.errorCount, 3);
      logic.clearWrongMatch();

      // Emparejar el primer par correctamente
      final right0 = mp.rightWords
          .indexWhere((w) => w.japones == mp.leftWords[0].japones);
      logic.selectLeftWord(0);
      logic.selectRightWord(right0);
      expect(logic.isWordMatched(mp.leftWords[0]), isTrue);

      // Tocar de nuevo una palabra ya emparejada no debe hacer nada
      final beforeCorrect = logic.correctCount;
      logic.selectLeftWord(0);
      logic.selectRightWord(right0);
      expect(logic.correctCount, beforeCorrect);
    });
  });
}
