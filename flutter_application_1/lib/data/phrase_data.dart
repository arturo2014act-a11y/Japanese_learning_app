import 'phrase_models.dart';

// Todas las frases básicas centralizadas por categoría
const List<BasicPhrase> allBasicPhrases = [
  // --- Saludos ---
  BasicPhrase(
    japones: 'おはようございます',
    romaji: 'ohayou gozaimasu',
    espanol: 'Buenos días',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/saludos_bas.png',
    categoria: 'Saludos',
  ),
  BasicPhrase(
    japones: 'こんにちは',
    romaji: 'konnichiwa',
    espanol: 'Hola',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/saludos_bas.png',
    categoria: 'Saludos',
  ),
  BasicPhrase(
    japones: 'こんばんは',
    romaji: 'konbanwa',
    espanol: 'Buenas noches',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/saludos_bas.png',
    categoria: 'Saludos',
  ),
  BasicPhrase(
    japones: 'げんきです',
    romaji: 'genki desu',
    espanol: '¿Cómo estas?',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/saludos_bas.png',
    categoria: 'Saludos',
  ),
  BasicPhrase(
    japones: 'はじめまして',
    romaji: 'hajimemashite',
    espanol: 'Mucho gusto',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/saludos_bas.png',
    categoria: 'Saludos',
  ),
  BasicPhrase(
    japones: 'ありがとう',
    romaji: 'Arigatou',
    espanol: 'Gracias',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/saludos_bas.png',
    categoria: 'Saludos',
  ),

  // --- Despedidas ---
  BasicPhrase(
    japones: 'さようなら',
    romaji: 'sayounara',
    espanol: 'Adiós',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/despedida_bas.png',
    categoria: 'Despedidas',
  ),
  BasicPhrase(
    japones: 'またね',
    romaji: 'mata ne',
    espanol: 'Hasta luego',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/despedida_bas.png',
    categoria: 'Despedidas',
  ),
  BasicPhrase(
    japones: 'じゃあまた',
    romaji: 'Jaa mata',
    espanol: 'Nos vemos',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/despedida_bas.png',
    categoria: 'Despedidas',
  ),
  BasicPhrase(
    japones: 'おやすみなさい',
    romaji: 'oyasuminasai',
    espanol: 'Buenas noches',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/despedida_bas.png',
    categoria: 'Despedidas',
  ),
  BasicPhrase(
    japones: 'またあした',
    romaji: 'mata ashita',
    espanol: 'Hasta mañana',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/despedida_bas.png',
    categoria: 'Despedidas',
  ),
  BasicPhrase(
    japones: 'いってきます',
    romaji: 'ittekimasu',
    espanol: 'Ya me voy',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/despedida_bas.png',
    categoria: 'Despedidas',
  ),

  // --- Presentación ---
  BasicPhrase(
    japones: 'わたしはけんです',
    romaji: 'watashi wa ken desu',
    espanol: 'Soy Ken',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/presentacion_bas.png',
    categoria: 'Presentación',
  ),
  BasicPhrase(
    japones: 'おなまえわなんですか',
    romaji: 'onamae wa nan desu ka',
    espanol: '¿Cómo te llamas?',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/presentacion_bas.png',
    categoria: 'Presentación',
  ),
  BasicPhrase(
    japones: 'わたしのなまえはけんです',
    romaji: 'watashi no namae wa ken desu',
    espanol: 'Mi nombre es Ken',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/presentacion_bas.png',
    categoria: 'Presentación',
  ),
  BasicPhrase(
    japones: 'メキシコじんです',
    romaji: 'mekiko jin desu',
    espanol: 'Soy de México',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/presentacion_bas.png',
    categoria: 'Presentación',
  ),
  BasicPhrase(
    japones: 'メキシコからきました',
    romaji: 'mekiko kara kimashita',
    espanol: 'Vengo de México',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/presentacion_bas.png',
    categoria: 'Presentación',
  ),
  BasicPhrase(
    japones: 'よろしくおねがいします',
    romaji: 'yoroshiku onegaishimasu',
    espanol: 'Mucho gusto',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/presentacion_bas.png',
    categoria: 'Presentación',
  ),

  // --- Hora ---
  BasicPhrase(
    japones: 'いまなんじですか',
    romaji: 'ima nanji desu ka',
    espanol: '¿Qué hora es?',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/hora_bas.png',
    categoria: 'Hora',
  ),
  BasicPhrase(
    japones: 'なんじですか',
    romaji: 'nanji desu ka',
    espanol: '¿A qué hora?',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/hora_bas.png',
    categoria: 'Hora',
  ),
  BasicPhrase(
    japones: 'いちじです',
    romaji: 'ichi ji desu',
    espanol: 'Es la una',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/hora_bas.png',
    categoria: 'Hora',
  ),
  BasicPhrase(
    japones: 'ごじはんです',
    romaji: 'go ji wa ndesu',
    espanol: 'Son las cinco',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/hora_bas.png',
    categoria: 'Hora',
  ),
  BasicPhrase(
    japones: 'ごぜん',
    romaji: 'go zen',
    espanol: 'Es la mañana',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/hora_bas.png',
    categoria: 'Hora',
  ),
  BasicPhrase(
    japones: 'ごご',
    romaji: 'go go',
    espanol: 'Es la tarde',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/hora_bas.png',
    categoria: 'Hora',
  ),

  // --- Describir ---
  BasicPhrase(
    japones: 'ちいさいです',
    romaji: 'chiisai desu',
    espanol: 'Es pequeño',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/describir_bas.png',
    categoria: 'Describir',
  ),
  BasicPhrase(
    japones: 'おおきいです',
    romaji: 'ookii desu',
    espanol: 'Es grande',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/describir_bas.png',
    categoria: 'Describir',
  ),
  BasicPhrase(
    japones: 'たのしです',
    romaji: 'tanoshii desu',
    espanol: 'Es divertido',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/describir_bas.png',
    categoria: 'Describir',
  ),
  BasicPhrase(
    japones: 'おもしろいです',
    romaji: 'omoshiroi desu',
    espanol: 'Es interesante',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/describir_bas.png',
    categoria: 'Describir',
  ),
  BasicPhrase(
    japones: 'かわいいです',
    romaji: 'kawaii desu',
    espanol: 'Es lindo',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/describir_bas.png',
    categoria: 'Describir',
  ),
  BasicPhrase(
    japones: 'おいしいです',
    romaji: 'oishii desu',
    espanol: 'Es delicioso',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/describir_bas.png',
    categoria: 'Describir',
  ),

  // --- Preguntar ---
  BasicPhrase(
    japones: 'これはなんですか',
    romaji: 'kore wa nan desu ka',
    espanol: '¿Qué es esto?',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/preguntar_bas.png',
    categoria: 'Preguntar',
  ),
  BasicPhrase(
    japones: 'あれはなんですか',
    romaji: 'are wa nan desu ka',
    espanol: '¿Qué es eso?',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/preguntar_bas.png',
    categoria: 'Preguntar',
  ),
  BasicPhrase(
    japones: 'どこですか',
    romaji: 'doko desu ka',
    espanol: '¿Dónde está?',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/preguntar_bas.png',
    categoria: 'Preguntar',
  ),
  BasicPhrase(
    japones: 'だれですか',
    romaji: 'dare desu ka',
    espanol: '¿Quién es?',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/preguntar_bas.png',
    categoria: 'Preguntar',
  ),
  BasicPhrase(
    japones: 'いくらですか',
    romaji: 'ikura desu ka',
    espanol: '¿Cuánto cuesta?',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/preguntar_bas.png',
    categoria: 'Preguntar',
  ),
  BasicPhrase(
    japones: 'なぜですか',
    romaji: 'naze desu ka',
    espanol: '¿Por qué?',
    imagenAsset: 'https://hypvnahyovpmnkxzbhms.supabase.co/storage/v1/object/public/app-assets/preguntar_bas.png',
    categoria: 'Preguntar',
  ),
];

// Función auxiliar para obtener las frases de una categoría específica
List<BasicPhrase> getPhrasesByCategory(String categoria) {
  return allBasicPhrases.where((p) => p.categoria == categoria).toList();
}

// Preguntas contextuales para el Ejercicio 2 (Respuesta contextual)
const List<ContextualQuestion> contextualQuestions = [
  ContextualQuestion(
    preguntaJapones: 'おなまえはなんですか？',
    preguntaRomaji: 'Onamae wa nan desu ka?',
    preguntaEspanol: '¿Cómo te llamas?',
    respuestaCorrecta: BasicPhrase(
      japones: 'わたしはけんです',
      romaji: 'watashi wa ken desu',
      espanol: 'Soy Ken',
      categoria: 'Presentación',
    ),
    explicacion: 'Cuando te preguntan tu nombre, respondes diciendo "わたしは [nombre] です" (Soy ...).',
    categoria: 'Presentación',
  ),
  ContextualQuestion(
    preguntaJapones: 'いまなんじですか？',
    preguntaRomaji: 'Ima nanji desu ka?',
    preguntaEspanol: '¿Qué hora es ahora?',
    respuestaCorrecta: BasicPhrase(
      japones: 'いちじです',
      romaji: 'ichi ji desu',
      espanol: 'Es la una',
      categoria: 'Hora',
    ),
    explicacion: 'Para responder qué hora es, se dice la hora seguida de "です" (por ejemplo: いちじです = Es la una).',
    categoria: 'Hora',
  ),
  ContextualQuestion(
    preguntaJapones: 'これはなんですか？',
    preguntaRomaji: 'Kore wa nan desu ka?',
    preguntaEspanol: '¿Qué es esto?',
    respuestaCorrecta: BasicPhrase(
      japones: 'ほん です',
      romaji: 'hon desu',
      espanol: 'Es un libro',
      categoria: 'Preguntar',
    ),
    explicacion: 'Al preguntar "¿Qué es esto?", se responde nombrando el objeto seguido de "です".',
    categoria: 'Preguntar',
  ),
  ContextualQuestion(
    preguntaJapones: 'おはようございます',
    preguntaRomaji: 'Ohayou gozaimasu',
    preguntaEspanol: 'Te saludan por la mañana: "Buenos días"',
    respuestaCorrecta: BasicPhrase(
      japones: 'おはようございます',
      romaji: 'ohayou gozaimasu',
      espanol: 'Buenos días',
      categoria: 'Saludos',
    ),
    explicacion: 'En japonés se responde al saludo matutino con la misma expresión: おはようございます.',
    categoria: 'Saludos',
  ),
  ContextualQuestion(
    preguntaJapones: 'またあした！',
    preguntaRomaji: 'Mata ashita!',
    preguntaEspanol: 'Un compañero se despide diciendo: "¡Hasta mañana!"',
    respuestaCorrecta: BasicPhrase(
      japones: 'じゃあまた',
      romaji: 'Jaa mata',
      espanol: 'Nos vemos',
      categoria: 'Despedidas',
    ),
    explicacion: 'Para despedirse de forma natural cuando alguien dice "Hasta mañana", se responde "じゃあまた" (Nos vemos).',
    categoria: 'Despedidas',
  ),
  ContextualQuestion(
    preguntaJapones: 'このケーキはどうですか？',
    preguntaRomaji: 'Kono keeki wa dou desu ka?',
    preguntaEspanol: 'Te preguntan qué te parece este pastel',
    respuestaCorrecta: BasicPhrase(
      japones: 'おいしいです',
      romaji: 'oishii desu',
      espanol: 'Es delicioso',
      categoria: 'Describir',
    ),
    explicacion: 'Para describir que una comida sabe bien, se usa "おいしいです" (Es delicioso).',
    categoria: 'Describir',
  ),
];
