import '../../../data/vocab_models.dart';

// Modalidades de ejercicio disponibles para practicar vocabulario
enum VocabExerciseType {
  multipleChoice, // Ejercicio 1: Selección de cuatro opciones
  matchPairs, // Ejercicio 2: Relacionar cinco pares
}

// Datos para el ejercicio de selección múltiple (4 opciones)
class VocabMultipleChoiceData {
  final VocabWord targetWord;
  final List<VocabWord> options;
  final int correctIndex;

  const VocabMultipleChoiceData({
    required this.targetWord,
    required this.options,
    required this.correctIndex,
  });
}

// Datos para el ejercicio de relacionar 5 pares
class VocabMatchPairsData {
  final List<VocabWord> leftWords; // Columna izquierda (japonés)
  final List<VocabWord> rightWords; // Columna derecha (español desordenado)

  const VocabMatchPairsData({
    required this.leftWords,
    required this.rightWords,
  });
}

// Contenedor de un ejercicio dentro de la sesión de práctica
class VocabQuestion {
  final VocabExerciseType type;
  final VocabMultipleChoiceData? multipleChoice;
  final VocabMatchPairsData? matchPairs;

  const VocabQuestion.multipleChoice(VocabMultipleChoiceData data)
      : type = VocabExerciseType.multipleChoice,
        multipleChoice = data,
        matchPairs = null;

  const VocabQuestion.matchPairs(VocabMatchPairsData data)
      : type = VocabExerciseType.matchPairs,
        multipleChoice = null,
        matchPairs = data;
}
