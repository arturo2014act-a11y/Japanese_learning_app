import 'kana_models.dart';

// Los 46 caracteres del hiragana
const List<KanaChar> hiraganaChars = [
  // Fila A
  KanaChar(kana: 'あ', romaji: 'a',   pronunciation: 'Se pronuncia: "a"'),
  KanaChar(kana: 'い', romaji: 'i',   pronunciation: 'Se pronuncia: "i"'),
  KanaChar(kana: 'う', romaji: 'u',   pronunciation: 'Se pronuncia: "u"'),
  KanaChar(kana: 'え', romaji: 'e',   pronunciation: 'Se pronuncia: "e"'),
  KanaChar(kana: 'お', romaji: 'o',   pronunciation: 'Se pronuncia: "o"'),
  // Fila Ka
  KanaChar(kana: 'か', romaji: 'ka',  pronunciation: 'Se pronuncia: "ka"'),
  KanaChar(kana: 'き', romaji: 'ki',  pronunciation: 'Se pronuncia: "ki"'),
  KanaChar(kana: 'く', romaji: 'ku',  pronunciation: 'Se pronuncia: "ku"'),
  KanaChar(kana: 'け', romaji: 'ke',  pronunciation: 'Se pronuncia: "ke"'),
  KanaChar(kana: 'こ', romaji: 'ko',  pronunciation: 'Se pronuncia: "ko"'),
  // Fila Sa
  KanaChar(kana: 'さ', romaji: 'sa',  pronunciation: 'Se pronuncia: "sa"'),
  KanaChar(kana: 'し', romaji: 'shi', pronunciation: 'Se pronuncia: "shi"'),
  KanaChar(kana: 'す', romaji: 'su',  pronunciation: 'Se pronuncia: "su"'),
  KanaChar(kana: 'せ', romaji: 'se',  pronunciation: 'Se pronuncia: "se"'),
  KanaChar(kana: 'そ', romaji: 'so',  pronunciation: 'Se pronuncia: "so"'),
  // Fila Ta
  KanaChar(kana: 'た', romaji: 'ta',  pronunciation: 'Se pronuncia: "ta"'),
  KanaChar(kana: 'ち', romaji: 'chi', pronunciation: 'Se pronuncia: "chi"'),
  KanaChar(kana: 'つ', romaji: 'tsu', pronunciation: 'Se pronuncia: "tsu"'),
  KanaChar(kana: 'て', romaji: 'te',  pronunciation: 'Se pronuncia: "te"'),
  KanaChar(kana: 'と', romaji: 'to',  pronunciation: 'Se pronuncia: "to"'),
  // Fila Na
  KanaChar(kana: 'な', romaji: 'na',  pronunciation: 'Se pronuncia: "na"'),
  KanaChar(kana: 'に', romaji: 'ni',  pronunciation: 'Se pronuncia: "ni"'),
  KanaChar(kana: 'ぬ', romaji: 'nu',  pronunciation: 'Se pronuncia: "nu"'),
  KanaChar(kana: 'ね', romaji: 'ne',  pronunciation: 'Se pronuncia: "ne"'),
  KanaChar(kana: 'の', romaji: 'no',  pronunciation: 'Se pronuncia: "no"'),
  // Fila Ha
  KanaChar(kana: 'は', romaji: 'ha',  pronunciation: 'Se pronuncia: "ha"'),
  KanaChar(kana: 'ひ', romaji: 'hi',  pronunciation: 'Se pronuncia: "hi"'),
  KanaChar(kana: 'ふ', romaji: 'fu',  pronunciation: 'Se pronuncia: "fu"'),
  KanaChar(kana: 'へ', romaji: 'he',  pronunciation: 'Se pronuncia: "he"'),
  KanaChar(kana: 'ほ', romaji: 'ho',  pronunciation: 'Se pronuncia: "ho"'),
  // Fila Ma
  KanaChar(kana: 'ま', romaji: 'ma',  pronunciation: 'Se pronuncia: "ma"'),
  KanaChar(kana: 'み', romaji: 'mi',  pronunciation: 'Se pronuncia: "mi"'),
  KanaChar(kana: 'む', romaji: 'mu',  pronunciation: 'Se pronuncia: "mu"'),
  KanaChar(kana: 'め', romaji: 'me',  pronunciation: 'Se pronuncia: "me"'),
  KanaChar(kana: 'も', romaji: 'mo',  pronunciation: 'Se pronuncia: "mo"'),
  // Fila Ya
  KanaChar(kana: 'や', romaji: 'ya',  pronunciation: 'Se pronuncia: "ya"'),
  KanaChar(kana: 'ゆ', romaji: 'yu',  pronunciation: 'Se pronuncia: "yu"'),
  KanaChar(kana: 'よ', romaji: 'yo',  pronunciation: 'Se pronuncia: "yo"'),
  // Fila Ra
  KanaChar(kana: 'ら', romaji: 'ra',  pronunciation: 'Se pronuncia: "ra"'),
  KanaChar(kana: 'り', romaji: 'ri',  pronunciation: 'Se pronuncia: "ri"'),
  KanaChar(kana: 'る', romaji: 'ru',  pronunciation: 'Se pronuncia: "ru"'),
  KanaChar(kana: 'れ', romaji: 're',  pronunciation: 'Se pronuncia: "re"'),
  KanaChar(kana: 'ろ', romaji: 'ro',  pronunciation: 'Se pronuncia: "ro"'),
  // Fila Wa / N
  KanaChar(kana: 'わ', romaji: 'wa',  pronunciation: 'Se pronuncia: "wa"'),
  KanaChar(kana: 'を', romaji: 'wo',  pronunciation: 'Se pronuncia: "wo"'),
  KanaChar(kana: 'ん', romaji: 'n',   pronunciation: 'Se pronuncia: "n"'),
];

// Palabras reales para los ejercicios de tipo 2
const List<PracticeWord> hiraganaWords = [
  PracticeWord(romaji: 'asa',    spanish: 'mañana',       kanaWord: 'あさ',   chars: ['あ', 'さ']),
  PracticeWord(romaji: 'ie',     spanish: 'casa',         kanaWord: 'いえ',   chars: ['い', 'え']),
  PracticeWord(romaji: 'ue',     spanish: 'arriba',       kanaWord: 'うえ',   chars: ['う', 'え']),
  PracticeWord(romaji: 'eki',    spanish: 'estación',     kanaWord: 'えき',   chars: ['え', 'き']),
  PracticeWord(romaji: 'oka',    spanish: 'colina',       kanaWord: 'おか',   chars: ['お', 'か']),
  PracticeWord(romaji: 'kiku',   spanish: 'crisantemo',   kanaWord: 'きく',   chars: ['き', 'く']),
  PracticeWord(romaji: 'kusa',   spanish: 'hierba',       kanaWord: 'くさ',   chars: ['く', 'さ']),
  PracticeWord(romaji: 'kesa',   spanish: 'esta mañana',  kanaWord: 'けさ',   chars: ['け', 'さ']),
  PracticeWord(romaji: 'koe',    spanish: 'voz',          kanaWord: 'こえ',   chars: ['こ', 'え']),
  PracticeWord(romaji: 'sakana', spanish: 'pez',          kanaWord: 'さかな', chars: ['さ', 'か', 'な']),
  PracticeWord(romaji: 'shio',   spanish: 'sal',          kanaWord: 'しお',   chars: ['し', 'お']),
  PracticeWord(romaji: 'sushi',  spanish: 'sushi',        kanaWord: 'すし',   chars: ['す', 'し']),
  PracticeWord(romaji: 'sora',   spanish: 'cielo',        kanaWord: 'そら',   chars: ['そ', 'ら']),
  PracticeWord(romaji: 'tako',   spanish: 'pulpo',        kanaWord: 'たこ',   chars: ['た', 'こ']),
  PracticeWord(romaji: 'tsuki',  spanish: 'luna',         kanaWord: 'つき',   chars: ['つ', 'き']),
  PracticeWord(romaji: 'teki',   spanish: 'enemigo',      kanaWord: 'てき',   chars: ['て', 'き']),
  PracticeWord(romaji: 'tori',   spanish: 'pájaro',       kanaWord: 'とり',   chars: ['と', 'り']),
  PracticeWord(romaji: 'natsu',  spanish: 'verano',       kanaWord: 'なつ',   chars: ['な', 'つ']),
  PracticeWord(romaji: 'neko',   spanish: 'gato',         kanaWord: 'ねこ',   chars: ['ね', 'こ']),
  PracticeWord(romaji: 'hana',   spanish: 'flor',         kanaWord: 'はな',   chars: ['は', 'な']),
  PracticeWord(romaji: 'hiru',   spanish: 'mediodía',     kanaWord: 'ひる',   chars: ['ひ', 'る']),
  PracticeWord(romaji: 'fune',   spanish: 'barco',        kanaWord: 'ふね',   chars: ['ふ', 'ね']),
  PracticeWord(romaji: 'machi',  spanish: 'ciudad',       kanaWord: 'まち',   chars: ['ま', 'ち']),
  PracticeWord(romaji: 'mushi',  spanish: 'insecto',      kanaWord: 'むし',   chars: ['む', 'し']),
  PracticeWord(romaji: 'mori',   spanish: 'bosque',       kanaWord: 'もり',   chars: ['も', 'り']),
  PracticeWord(romaji: 'yama',   spanish: 'montaña',      kanaWord: 'やま',   chars: ['や', 'ま']),
  PracticeWord(romaji: 'yuki',   spanish: 'nieve',        kanaWord: 'ゆき',   chars: ['ゆ', 'き']),
  PracticeWord(romaji: 'yoru',   spanish: 'noche',        kanaWord: 'よる',   chars: ['よ', 'る']),
];
