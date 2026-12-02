import 'dart:math';
import '../../../data/vocab_models.dart';
import 'vocab_question.dart';

// Lógica de la sesión de práctica de vocabulario (sin ponderación ni dificultad adaptativa)
class VocabPracticeLogic {
  static const int defaultSessionLength = 8;
  static const int pairsCount = 5;
  static const int optionsCount = 4;

  final List<VocabWord> words;
  final Random _random;

  late List<VocabQuestion> _exercises;
  int _currentIndex = 0;
  int _completedCount = 0;
  int _correctCount = 0;
  int _errorCount = 0;

  // Estado del ejercicio actual (selección de 4 opciones)
  int? _selectedOptionIndex;
  bool _exerciseCompleted = false;

  // Estado del ejercicio actual (relacionar 5 pares)
  int? _selectedLeftIndex;
  int? _selectedRightIndex;
  int? _wrongLeftIndex;
  int? _wrongRightIndex;
  final Set<String> _matchedWords = {};

  VocabPracticeLogic({
    required this.words,
    Random? random,
  }) : _random = random ?? Random() {
    startSession();
  }

  // Getters para la interfaz
  int get totalExercises => _exercises.length;
  int get currentNumber => (_currentIndex + 1).clamp(1, totalExercises);
  int get completedCount => _completedCount;
  int get correctCount => _correctCount;
  int get errorCount => _errorCount;
  double get progress => totalExercises > 0
      ? (_completedCount / totalExercises).clamp(0.0, 1.0)
      : 0.0;

  VocabQuestion get currentQuestion => _exercises[_currentIndex];
  bool get isExerciseCompleted => _exerciseCompleted;
  bool get isSessionFinished => _currentIndex >= _exercises.length;

  int? get selectedOptionIndex => _selectedOptionIndex;
  int? get selectedLeftIndex => _selectedLeftIndex;
  int? get selectedRightIndex => _selectedRightIndex;
  int? get wrongLeftIndex => _wrongLeftIndex;
  int? get wrongRightIndex => _wrongRightIndex;

  bool isWordMatched(VocabWord word) => _matchedWords.contains(word.japones);

  // Reinicia toda la sesión con ejercicios aleatorios
  void startSession() {
    _exercises = _buildSessionExercises();
    _currentIndex = 0;
    _completedCount = 0;
    _correctCount = 0;
    _errorCount = 0;
    _resetExerciseState();
  }

  void _resetExerciseState() {
    _selectedOptionIndex = null;
    _exerciseCompleted = false;
    _selectedLeftIndex = null;
    _selectedRightIndex = null;
    _wrongLeftIndex = null;
    _wrongRightIndex = null;
    _matchedWords.clear();
  }

  // Genera 8 ejercicios mezclando selección de 4 opciones y relacionar 5 pares
  List<VocabQuestion> _buildSessionExercises() {
    final List<VocabQuestion> list = [];
    final canDoMatchPairs = words.length >= pairsCount;
    final matchPositions = canDoMatchPairs ? <int>{2, 6} : <int>{};

    String? lastTargetJapones;

    for (int i = 0; i < defaultSessionLength; i++) {
      if (matchPositions.contains(i)) {
        list.add(_createMatchPairsQuestion());
      } else {
        final question = _createMultipleChoiceQuestion(lastTargetJapones);
        lastTargetJapones = question.multipleChoice!.targetWord.japones;
        list.add(question);
      }
    }
    return list;
  }

  VocabQuestion _createMultipleChoiceQuestion(String? avoidJapones) {
    final pool = List<VocabWord>.from(words)..shuffle(_random);

    // Evita repetir exactamente la misma palabra en dos preguntas seguidas
    VocabWord target = pool.first;
    if (avoidJapones != null && pool.length > 1 && target.japones == avoidJapones) {
      target = pool[1];
    }

    final distractors = words
        .where((w) => w.japones != target.japones)
        .toList()
      ..shuffle(_random);

    final options = <VocabWord>[
      target,
      ...distractors.take(optionsCount - 1),
    ]..shuffle(_random);

    final correctIndex =
        options.indexWhere((w) => w.japones == target.japones);

    return VocabQuestion.multipleChoice(
      VocabMultipleChoiceData(
        targetWord: target,
        options: options,
        correctIndex: correctIndex,
      ),
    );
  }

  VocabQuestion _createMatchPairsQuestion() {
    final selected = (List<VocabWord>.from(words)..shuffle(_random))
        .take(pairsCount)
        .toList();

    final rightSide = List<VocabWord>.from(selected)..shuffle(_random);

    // Si quedó exactamente igual que la columna izquierda y hay suficientes elementos, reordenar
    if (rightSide.length > 1 && _hasSameOrder(selected, rightSide)) {
      final first = rightSide.removeAt(0);
      rightSide.add(first);
    }

    return VocabQuestion.matchPairs(
      VocabMatchPairsData(
        leftWords: selected,
        rightWords: rightSide,
      ),
    );
  }

  bool _hasSameOrder(List<VocabWord> a, List<VocabWord> b) {
    for (int i = 0; i < a.length; i++) {
      if (a[i].japones != b[i].japones) return false;
    }
    return true;
  }

  // --- Ejercicio 1: Selección de 4 opciones ---

  void selectMultipleChoiceOption(int index) {
    final data = currentQuestion.multipleChoice;
    if (data == null || _exerciseCompleted) return;

    _selectedOptionIndex = index;
    _exerciseCompleted = true;
    _completedCount++;

    if (index == data.correctIndex) {
      _correctCount++;
    } else {
      _errorCount++;
    }
  }

  // --- Ejercicio 2: Relacionar 5 pares ---

  // Devuelve true si se produjo un error de emparejamiento para mostrar feedback temporal
  bool selectLeftWord(int index) {
    final data = currentQuestion.matchPairs;
    if (data == null || _exerciseCompleted) return false;

    final word = data.leftWords[index];
    if (_matchedWords.contains(word.japones)) return false;

    _wrongLeftIndex = null;
    _wrongRightIndex = null;

    if (_selectedLeftIndex == index) {
      _selectedLeftIndex = null;
      return false;
    }

    _selectedLeftIndex = index;
    return _evaluatePairIfReady(data);
  }

  // Devuelve true si se produjo un error de emparejamiento para mostrar feedback temporal
  bool selectRightWord(int index) {
    final data = currentQuestion.matchPairs;
    if (data == null || _exerciseCompleted) return false;

    final word = data.rightWords[index];
    if (_matchedWords.contains(word.japones)) return false;

    _wrongLeftIndex = null;
    _wrongRightIndex = null;

    if (_selectedRightIndex == index) {
      _selectedRightIndex = null;
      return false;
    }

    _selectedRightIndex = index;
    return _evaluatePairIfReady(data);
  }

  bool _evaluatePairIfReady(VocabMatchPairsData data) {
    if (_selectedLeftIndex == null || _selectedRightIndex == null) {
      return false;
    }

    final leftWord = data.leftWords[_selectedLeftIndex!];
    final rightWord = data.rightWords[_selectedRightIndex!];

    if (leftWord.japones == rightWord.japones) {
      _matchedWords.add(leftWord.japones);
      _correctCount++;
      _selectedLeftIndex = null;
      _selectedRightIndex = null;

      if (_matchedWords.length >= data.leftWords.length) {
        _exerciseCompleted = true;
        _completedCount++;
      }
      return false;
    } else {
      _errorCount++;
      _wrongLeftIndex = _selectedLeftIndex;
      _wrongRightIndex = _selectedRightIndex;
      _selectedLeftIndex = null;
      _selectedRightIndex = null;
      return true;
    }
  }

  void clearWrongMatch() {
    _wrongLeftIndex = null;
    _wrongRightIndex = null;
  }

  // Avanza al siguiente ejercicio; retorna true si la sesión terminó
  bool nextExercise() {
    if (_currentIndex + 1 >= _exercises.length) {
      _currentIndex = _exercises.length;
      return true;
    }
    _currentIndex++;
    _resetExerciseState();
    return false;
  }
}
