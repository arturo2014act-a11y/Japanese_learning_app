import 'package:flutter_tts/flutter_tts.dart';

// Servicio sencillo para pronunciar letras o palabras en japones
class TtsService {
  TtsService._();
  static final TtsService instance = TtsService._();

  final FlutterTts _tts = FlutterTts();
  bool _inicializado = false;

  Future<void> _init() async {
    if (_inicializado) return;
    await _tts.setLanguage('ja-JP');
    await _tts.setSpeechRate(0.45); // Velocidad clara para aprender
    await _tts.setPitch(1.0);
    _inicializado = true;
  }

  // Pronuncia el texto en japones
  Future<void> hablar(String texto) async {
    await _init();
    await _tts.stop();
    await _tts.speak(texto);
  }
}
