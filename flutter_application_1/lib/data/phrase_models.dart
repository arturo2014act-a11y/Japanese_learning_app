// Modelo unificado para cualquier frase básica
class BasicPhrase {
  final String japones;
  final String romaji;
  final String espanol;
  final String? imagenAsset;
  final String categoria;

  const BasicPhrase({
    required this.japones,
    required this.romaji,
    required this.espanol,
    this.imagenAsset,
    required this.categoria,
  });
}

// Modelo para las preguntas del Ejercicio 2 (Respuesta contextual)
class ContextualQuestion {
  final String preguntaJapones;
  final String preguntaRomaji;
  final String preguntaEspanol;
  final BasicPhrase respuestaCorrecta;
  final String explicacion;
  final String categoria;

  const ContextualQuestion({
    required this.preguntaJapones,
    required this.preguntaRomaji,
    required this.preguntaEspanol,
    required this.respuestaCorrecta,
    required this.explicacion,
    required this.categoria,
  });
}
