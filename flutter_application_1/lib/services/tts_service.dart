import 'package:flutter_tts/flutter_tts.dart';

// Servicio sencillo para pronunciar letras o palabras en japones
class TtsService {
  TtsService._();
  static final TtsService instance = TtsService._();

  final FlutterTts _tts = FlutterTts();
  bool _inicializado = false;

  // Pre-inicializa el motor de voz para que responda al instante al primer toque
  Future<void> init() async {
    if (_inicializado) return;
    _inicializado = true;
    await _tts.setLanguage('ja-JP');
    await _tts.setSpeechRate(0.5);
    await _tts.setPitch(1.0);
    await _tts.awaitSpeakCompletion(false);
  }

  // Pronuncia el texto en japones sin bloquear la interfaz
  Future<void> hablar(String texto) async {
    if (!_inicializado) {
      await init();
    }
    _tts.stop();
    _tts.speak(texto);
  }

  // Detiene cualquier audio que esté sonando
  Future<void> detener() async {
    await _tts.stop();
  }
}
