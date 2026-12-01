import 'kana_models.dart';

// Los 46 caracteres del katakana
const List<KanaChar> katakanaChars = [
  // Fila A
  KanaChar(kana: 'ア', romaji: 'a',   pronunciation: 'Se pronuncia: "a"'),
  KanaChar(kana: 'イ', romaji: 'i',   pronunciation: 'Se pronuncia: "i"'),
  KanaChar(kana: 'ウ', romaji: 'u',   pronunciation: 'Se pronuncia: "u"'),
  KanaChar(kana: 'エ', romaji: 'e',   pronunciation: 'Se pronuncia: "e"'),
  KanaChar(kana: 'オ', romaji: 'o',   pronunciation: 'Se pronuncia: "o"'),
  // Fila Ka
  KanaChar(kana: 'カ', romaji: 'ka',  pronunciation: 'Se pronuncia: "ka"'),
  KanaChar(kana: 'キ', romaji: 'ki',  pronunciation: 'Se pronuncia: "ki"'),
  KanaChar(kana: 'ク', romaji: 'ku',  pronunciation: 'Se pronuncia: "ku"'),
  KanaChar(kana: 'ケ', romaji: 'ke',  pronunciation: 'Se pronuncia: "ke"'),
  KanaChar(kana: 'コ', romaji: 'ko',  pronunciation: 'Se pronuncia: "ko"'),
  // Fila Sa
  KanaChar(kana: 'サ', romaji: 'sa',  pronunciation: 'Se pronuncia: "sa"'),
  KanaChar(kana: 'シ', romaji: 'shi', pronunciation: 'Se pronuncia: "shi"'),
  KanaChar(kana: 'ス', romaji: 'su',  pronunciation: 'Se pronuncia: "su"'),
  KanaChar(kana: 'セ', romaji: 'se',  pronunciation: 'Se pronuncia: "se"'),
  KanaChar(kana: 'ソ', romaji: 'so',  pronunciation: 'Se pronuncia: "so"'),
  // Fila Ta
  KanaChar(kana: 'タ', romaji: 'ta',  pronunciation: 'Se pronuncia: "ta"'),
  KanaChar(kana: 'チ', romaji: 'chi', pronunciation: 'Se pronuncia: "chi"'),
  KanaChar(kana: 'ツ', romaji: 'tsu', pronunciation: 'Se pronuncia: "tsu"'),
  KanaChar(kana: 'テ', romaji: 'te',  pronunciation: 'Se pronuncia: "te"'),
  KanaChar(kana: 'ト', romaji: 'to',  pronunciation: 'Se pronuncia: "to"'),
  // Fila Na
  KanaChar(kana: 'ナ', romaji: 'na',  pronunciation: 'Se pronuncia: "na"'),
  KanaChar(kana: 'ニ', romaji: 'ni',  pronunciation: 'Se pronuncia: "ni"'),
  KanaChar(kana: 'ヌ', romaji: 'nu',  pronunciation: 'Se pronuncia: "nu"'),
  KanaChar(kana: 'ネ', romaji: 'ne',  pronunciation: 'Se pronuncia: "ne"'),
  KanaChar(kana: 'ノ', romaji: 'no',  pronunciation: 'Se pronuncia: "no"'),
  // Fila Ha
  KanaChar(kana: 'ハ', romaji: 'ha',  pronunciation: 'Se pronuncia: "ha"'),
  KanaChar(kana: 'ヒ', romaji: 'hi',  pronunciation: 'Se pronuncia: "hi"'),
  KanaChar(kana: 'フ', romaji: 'fu',  pronunciation: 'Se pronuncia: "fu"'),
  KanaChar(kana: 'ヘ', romaji: 'he',  pronunciation: 'Se pronuncia: "he"'),
  KanaChar(kana: 'ホ', romaji: 'ho',  pronunciation: 'Se pronuncia: "ho"'),
  // Fila Ma
  KanaChar(kana: 'マ', romaji: 'ma',  pronunciation: 'Se pronuncia: "ma"'),
  KanaChar(kana: 'ミ', romaji: 'mi',  pronunciation: 'Se pronuncia: "mi"'),
  KanaChar(kana: 'ム', romaji: 'mu',  pronunciation: 'Se pronuncia: "mu"'),
  KanaChar(kana: 'メ', romaji: 'me',  pronunciation: 'Se pronuncia: "me"'),
  KanaChar(kana: 'モ', romaji: 'mo',  pronunciation: 'Se pronuncia: "mo"'),
  // Fila Ya
  KanaChar(kana: 'ヤ', romaji: 'ya',  pronunciation: 'Se pronuncia: "ya"'),
  KanaChar(kana: 'ユ', romaji: 'yu',  pronunciation: 'Se pronuncia: "yu"'),
  KanaChar(kana: 'ヨ', romaji: 'yo',  pronunciation: 'Se pronuncia: "yo"'),
  // Fila Ra
  KanaChar(kana: 'ラ', romaji: 'ra',  pronunciation: 'Se pronuncia: "ra"'),
  KanaChar(kana: 'リ', romaji: 'ri',  pronunciation: 'Se pronuncia: "ri"'),
  KanaChar(kana: 'ル', romaji: 'ru',  pronunciation: 'Se pronuncia: "ru"'),
  KanaChar(kana: 'レ', romaji: 're',  pronunciation: 'Se pronuncia: "re"'),
  KanaChar(kana: 'ロ', romaji: 'ro',  pronunciation: 'Se pronuncia: "ro"'),
  // Fila Wa / N
  KanaChar(kana: 'ワ', romaji: 'wa',  pronunciation: 'Se pronuncia: "wa"'),
  KanaChar(kana: 'ヲ', romaji: 'wo',  pronunciation: 'Se pronuncia: "wo"'),
  KanaChar(kana: 'ン', romaji: 'n',   pronunciation: 'Se pronuncia: "n"'),
];

// Palabras reales para los ejercicios de tipo 2 de Katakana
const List<PracticeWord> katakanaWords = [
  PracticeWord(romaji: 'terebi',    spanish: 'televisión',  kanaWord: 'テレビ',       chars: ['テ', 'レ', 'ビ']),
  PracticeWord(romaji: 'kamera',    spanish: 'cámara',      kanaWord: 'カメラ',       chars: ['カ', 'メ', 'ラ']),
  PracticeWord(romaji: 'rajio',     spanish: 'radio',       kanaWord: 'ラジオ',       chars: ['ラ', 'ジ', 'オ']),
  PracticeWord(romaji: 'takushii',  spanish: 'taxi',        kanaWord: 'タクシー',     chars: ['タ', 'ク', 'シ', 'ー']),
  PracticeWord(romaji: 'hoteru',    spanish: 'hotel',       kanaWord: 'ホテル',       chars: ['ホ', 'テ', 'ル']),
  PracticeWord(romaji: 'resutoran', spanish: 'restaurante', kanaWord: 'レストラン',   chars: ['レ', 'ス', 'ト', 'ラ', 'ン']),
  PracticeWord(romaji: 'konpyuutaa',spanish: 'computadora', kanaWord: 'コンピューター', chars: ['コ', 'ン', 'ピ', 'ュ', 'ー', 'タ']),
  PracticeWord(romaji: 'pen',       spanish: 'bolígrafo',   kanaWord: 'ペン',         chars: ['ペ', 'ン']),
  PracticeWord(romaji: 'nooto',     spanish: 'cuaderno',    kanaWord: 'ノート',       chars: ['ノ', 'ー', 'ト']),
  PracticeWord(romaji: 'isu',       spanish: 'silla',       kanaWord: 'イス',         chars: ['イ', 'ス']),
  PracticeWord(romaji: 'doa',       spanish: 'puerta',      kanaWord: 'ドア',         chars: ['ド', 'ア']),
  PracticeWord(romaji: 'beddo',     spanish: 'cama',        kanaWord: 'ベッド',       chars: ['ベ', 'ッ', 'ド']),
  PracticeWord(romaji: 'koohii',    spanish: 'café',        kanaWord: 'コーヒー',     chars: ['コ', 'ー', 'ヒ']),
  PracticeWord(romaji: 'juusu',     spanish: 'jugo',        kanaWord: 'ジュース',     chars: ['ジ', 'ュ', 'ー', 'ス']),
  PracticeWord(romaji: 'pan',       spanish: 'pan',         kanaWord: 'パン',         chars: ['パ', 'ン']),
  PracticeWord(romaji: 'sando',     spanish: 'sándwich',    kanaWord: 'サンド',       chars: ['サ', 'ン', 'ド']),
  PracticeWord(romaji: 'aisu',      spanish: 'helado',      kanaWord: 'アイス',       chars: ['ア', 'イ', 'ス']),
  PracticeWord(romaji: 'orenji',    spanish: 'naranja',     kanaWord: 'オレンジ',     chars: ['オ', 'レ', 'ン', 'ジ']),
  PracticeWord(romaji: 'banana',    spanish: 'plátano',     kanaWord: 'バナナ',       chars: ['バ', 'ナ']),
  PracticeWord(romaji: 'tomato',    spanish: 'tomate',      kanaWord: 'トマト',       chars: ['ト', 'マ', 'ト']),
  PracticeWord(romaji: 'resutoran', spanish: 'restaurante', kanaWord: 'レストラン',   chars: ['レ', 'ス', 'ト', 'ラ', 'ン']),
  PracticeWord(romaji: 'kamera',    spanish: 'cámara',      kanaWord: 'カメラ',       chars: ['カ', 'メ', 'ラ']),
  PracticeWord(romaji: 'amerika',   spanish: 'Estados Unidos', kanaWord: 'アメリカ', chars: ['ア', 'メ', 'リ', 'カ']),
  PracticeWord(romaji: 'indonesia', spanish: 'Indonesia',   kanaWord: 'インドネシア', chars: ['イ', 'ン', 'ド', 'ネ', 'シ', 'ア']),
  PracticeWord(romaji: 'kurisumasu',spanish: 'Navidad',     kanaWord: 'クリスマス',   chars: ['ク', 'リ', 'ス', 'マ', 'ス']),
  PracticeWord(romaji: 'aisu kuriimu', spanish: 'helado de crema', kanaWord: 'アイスクリーム', chars: ['ア', 'イ', 'ス', 'ク', 'リ', 'ー', 'ム']),
  PracticeWord(romaji: 'gorufu',    spanish: 'golf',        kanaWord: 'ゴルフ',       chars: ['ゴ', 'ル', 'フ']),
  PracticeWord(romaji: 'supootsu',  spanish: 'deportes',    kanaWord: 'スポーツ',     chars: ['ス', 'ポ', 'ー', 'ツ']),
];