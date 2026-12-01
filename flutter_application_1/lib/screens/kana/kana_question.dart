// estados posibles dentro de la sesión de práctica
enum PracticeStep { introCard, exercise }

// modelo que representa una pregunta generada durante la práctica de kana
class KanaQuestion {
  final int type; // 1 = kana a romaji  |  2 = romaji a palabra en kana
  final String questionText;
  final String? displayKana; // solo para tipo 1
  final List<String> options; // 4 opciones
  final int correctIndex;
  final List<String> relatedKana; // kana asociados para ajustar su peso

  const KanaQuestion({
    required this.type,
    required this.questionText,
    this.displayKana,
    required this.options,
    required this.correctIndex,
    required this.relatedKana,
  });
}
