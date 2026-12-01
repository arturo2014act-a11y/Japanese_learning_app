// Modelo de un carácter de silabario (Hiragana o Katakana)
class KanaChar {
  final String kana;
  final String romaji;
  final String pronunciation;

  const KanaChar({
    required this.kana,
    required this.romaji,
    required this.pronunciation,
  });
}

// Modelo de una palabra de práctica
class PracticeWord {
  final String romaji;
  final String spanish;
  final String kanaWord;
  final List<String> chars; // Kana que el usuario debe conocer para que aparezca la pregunta

  const PracticeWord({
    required this.romaji,
    required this.spanish,
    required this.kanaWord,
    required this.chars,
  });
}
