import 'dart:math';
import '../../data/kana_models.dart';
import 'kana_question.dart';

// Esto es pa toda la logica del codigo pa la practica de los kana
class KanaPracticeLogic {
  // ajustes y limites de peso para los kana conocidos
  static const int minWeight = 1;
  static const int initialWeight = 3;
  static const int maxWeight = 8;
  static const int wrongPenalty = 2;
  static const int correctReward = 1;

  final List<KanaChar> chars;
  final List<PracticeWord> words;
  final Random _random;

  late int _totalQuestions;
  int _answeredCount = 0;
  int _correctCount = 0;

  // kanas que conoce
  final Set<String> _learnedKana = {};
  // peso actual de cada kana conocido
  final Map<String, int> _kanaWeights = {};

  PracticeStep _step = PracticeStep.introCard;
  KanaChar? _introChar;
  KanaQuestion? _question;
  int? _selectedIndex;
  bool _answered = false;
  String? _lastKanaUsed;
  String? _lastWordUsed;
  int _lastExerciseType = 0;

  KanaPracticeLogic({
    required this.chars,
    required this.words,
    Random? random,
  }) : _random = random ?? Random() {
    startSession();
  }

  // lectura pa la interfaz
  int get totalQuestions => _totalQuestions;
  int get answeredCount => _answeredCount;
  int get correctCount => _correctCount;
  PracticeStep get step => _step;
  KanaChar? get introChar => _introChar;
  KanaQuestion? get currentQuestion => _question;
  int? get selectedIndex => _selectedIndex;
  bool get answered => _answered;
  bool get isFinished => _answeredCount >= _totalQuestions;
  double get progress => _totalQuestions > 0
      ? (_answeredCount / _totalQuestions).clamp(0.0, 1.0)
      : 0.0;

  // nueva sesion para reiniciar el progreso y los pesos de los kana
  void startSession() {
    _totalQuestions = 10 + _random.nextInt(6);
    _answeredCount = 0;
    _correctCount = 0;
    _learnedKana.clear();
    _kanaWeights.clear();
    _selectedIndex = null;
    _answered = false;
    _lastKanaUsed = null;
    _lastWordUsed = null;
    _lastExerciseType = 0;
    nextStep();
  }

  // decide el siguiente paso, retorna true si la sesión ya terminó
  bool nextStep() {
    if (isFinished) {
      return true;
    }

    final unlearned =
        chars.where((c) => !_learnedKana.contains(c.kana)).toList();

    // introducir un nuevo kana si no hay ninguno aprendido o con cierta probabilidad
    bool shouldIntroduce = _learnedKana.isEmpty;
    if (!shouldIntroduce &&
        unlearned.isNotEmpty &&
        _random.nextDouble() < 0.25) {
      shouldIntroduce = true;
    }

    if (shouldIntroduce && unlearned.isNotEmpty) {
      unlearned.shuffle(_random);
      _introChar = unlearned.first;
      _step = PracticeStep.introCard;
    } else {
      _generateExercise();
    }

    return false;
  }

  // confirma que lo vio y lo agrega a los kanas aprendidos
  void confirmIntro() {
    if (_introChar == null) return;
    final kana = _introChar!.kana;
    _learnedKana.add(kana);
    _kanaWeights[kana] = initialWeight;
    _generateExercise();
  }

  // evalua la respuesta seleccionada y actualiza los pesos de los kana
  void selectAnswer(int index) {
    if (_answered || _question == null) return; // pa bloquear respuesta doble

    final isCorrect = index == _question!.correctIndex;

    if (isCorrect) {
      _correctCount++;
      // disminuir peso al responder bien sin bajar del mínimo
      for (final kana in _question!.relatedKana) {
        final current = _kanaWeights[kana] ?? initialWeight;
        _kanaWeights[kana] =
            (current - correctReward).clamp(minWeight, maxWeight);
      }
    } else {
      // aumetar peso al responder mal sin pasar del máximo
      for (final kana in _question!.relatedKana) {
        final current = _kanaWeights[kana] ?? initialWeight;
        _kanaWeights[kana] =
            (current + wrongPenalty).clamp(minWeight, maxWeight);
      }
    }

    _answeredCount++;
    _selectedIndex = index;
    _answered = true;
  }

  // generar los ejercicios mezclados de tipo 1 y 2 sin repetir
  void _generateExercise() {
    final availableWords = _getAvailableWords();

    int type;
    if (availableWords.isNotEmpty &&
        _lastExerciseType != 2 &&
        _random.nextDouble() < 0.40) {
      type = 2;
    } else {
      type = 1;
    }

    if (type == 1) {
      _generateType1();
    } else {
      _generateType2(availableWords);
    }

    _lastExerciseType = type;
  }

  // palabras donde todos sus kana ya fueron introducidos al usuario
  List<PracticeWord> _getAvailableWords() {
    return words
        .where((w) => w.chars.every((c) => _learnedKana.contains(c)))
        .toList();
  }

  // seleccion aleatoria evitando repetir el último kana usado
  KanaChar _pickWeightedChar() {
    final learned = chars.where((c) => _learnedKana.contains(c.kana)).toList();

    final filtered = learned.where((c) => c.kana != _lastKanaUsed).toList();
    final candidates = filtered.isNotEmpty ? filtered : learned;

    int totalWeight = 0;
    for (final char in candidates) {
      totalWeight += _kanaWeights[char.kana] ?? initialWeight;
    }

    final roll = _random.nextInt(totalWeight);
    int accumulated = 0;
    for (final char in candidates) {
      accumulated += _kanaWeights[char.kana] ?? initialWeight;
      if (roll < accumulated) {
        return char;
      }
    }

    return candidates.last;
  }

  // Tipo 1: mostrar kana y elegir romaji
  void _generateType1() {
    final char = _pickWeightedChar();

    final allRomaji = chars
        .map((c) => c.romaji)
        .where((r) => r != char.romaji)
        .toList()
      ..shuffle(_random);

    final options = [char.romaji, ...allRomaji.take(3)]..shuffle(_random);
    final correctIndex = options.indexOf(char.romaji);

    _question = KanaQuestion(
      type: 1,
      questionText: '¿Qué romaji es este carácter?',
      displayKana: char.kana,
      options: options,
      correctIndex: correctIndex,
      relatedKana: [char.kana],
    );
    _selectedIndex = null;
    _answered = false;
    _step = PracticeStep.exercise;
    _lastKanaUsed = char.kana;
  }

  // Tipo 2: mostrar romaji de una palabra a elegir escritura en kana correcta
  void _generateType2(List<PracticeWord> available) {
    if (available.isEmpty) {
      _generateType1();
      return;
    }

    // evitar repetir la ultima palabra si hay otras opciones
    final filteredWords =
        available.where((w) => w.kanaWord != _lastWordUsed).toList();
    final wordCandidates =
        filteredWords.isNotEmpty ? filteredWords : available;

    wordCandidates.shuffle(_random);
    final word = wordCandidates.first;

    final allKanaList = chars.map((c) => c.kana).toList();
    final correctChars = word.kanaWord.split('');
    final Set<String> usedOptions = {word.kanaWord};
    final List<String> distractors = [];

    // generador de distractores aleatorios
    int attempts = 0;
    while (distractors.length < 3 && attempts < 60) {
      attempts++;
      final modified = List<String>.from(correctChars);
      final positions = List.generate(modified.length, (i) => i)
        ..shuffle(_random);
      final numToChange = _random.nextInt(modified.length) + 1;

      for (int i = 0; i < numToChange && i < positions.length; i++) {
        allKanaList.shuffle(_random);
        final pos = positions[i];
        final repl = allKanaList.firstWhere(
          (k) => k != modified[pos],
          orElse: () => modified[pos],
        );
        modified[pos] = repl;
      }

      final candidate = modified.join();
      if (!usedOptions.contains(candidate)) {
        usedOptions.add(candidate);
        distractors.add(candidate);
      }
    }

    // relleno de respaldo si no se generaron suficientes distractores
    while (distractors.length < 3) {
      allKanaList.shuffle(_random);
      final candidate = allKanaList.take(correctChars.length).join();
      if (!usedOptions.contains(candidate)) {
        usedOptions.add(candidate);
        distractors.add(candidate);
      } else {
        distractors.add(allKanaList.skip(1).take(correctChars.length).join());
        break;
      }
    }

    final options = [word.kanaWord, ...distractors]..shuffle(_random);
    final correctIndex = options.indexOf(word.kanaWord);

    _question = KanaQuestion(
      type: 2,
      questionText: 'Elige los símbolos correctos para "${word.romaji}"',
      options: options,
      correctIndex: correctIndex,
      relatedKana: word.chars,
    );
    _selectedIndex = null;
    _answered = false;
    _step = PracticeStep.exercise;
    _lastWordUsed = word.kanaWord;
  }
}
