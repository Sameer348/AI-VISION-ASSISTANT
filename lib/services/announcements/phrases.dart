import '../ai/detection.dart';
import '../ai/labels.dart';
import '../storage/settings_service.dart';

/// One language's spoken wording. `{w}` = where, `{n}` = object name, `{x}` = list.
class _Words {
  const _Words({
    required this.left,
    required this.ahead,
    required this.right,
    required this.critical,
    required this.mayBlock,
    required this.normal,
    required this.uncertain,
    required this.detectionOff,
    required this.started,
    required this.stopped,
    required this.paused,
    required this.resumed,
    required this.nothingToRepeat,
    required this.notUnderstood,
    required this.sample,
    required this.obstacles,
    required this.noKnownObstacle,
    required this.cameraPermission,
    required this.cameraUnavailable,
    required this.detectionFailed,
    required this.stoppedSpeaking,
    required this.starting,
    required this.stopping,
    required this.examples,
    this.sep = ', ',
    this.end = '.',
    this.capitalize = true,
  });

  final String left, ahead, right;
  final String critical, mayBlock, normal;
  final String uncertain, detectionOff, started, stopped, paused, resumed;
  final String nothingToRepeat, notUnderstood, sample, obstacles, noKnownObstacle;
  final String cameraPermission, cameraUnavailable, detectionFailed, stoppedSpeaking, starting, stopping;

  /// Example voice commands; each must be understood by `parseCommand` (tested).
  final List<String> examples;
  final String sep, end;
  final bool capitalize;
}

const _en = _Words(
  left: 'on your left',
  ahead: 'ahead',
  right: 'on your right',
  critical: 'Caution! {n} {w}.',
  mayBlock: 'Your path may be blocked by a {n} ahead.',
  normal: '{n} {w}.',
  uncertain: 'I can\'t clearly identify anything there.',
  detectionOff: 'Detection is off. Start detection first so I can look.',
  started: 'Detection started.',
  stopped: 'Detection stopped.',
  paused: 'Detection paused.',
  resumed: 'Detection resumed.',
  nothingToRepeat: 'There is no alert to repeat yet.',
  notUnderstood: 'Sorry, I didn\'t understand. Try: what is in front of me?',
  sample: 'This is a voice sample. Chair on your left.',
  obstacles: 'Possible obstacle ahead: {x}.',
  noKnownObstacle: 'I don\'t see a known obstacle ahead, but I can\'t confirm the path is clear. Keep using your cane.',
  cameraPermission: 'Camera permission is needed. Check the screen.',
  cameraUnavailable: 'The camera could not start.',
  detectionFailed: 'Detection stopped because of an error.',
  stoppedSpeaking: 'Stopped speaking.',
  starting: 'Starting detection.',
  stopping: 'Stopping detection.',
  examples: [
    'What is in front of me?',
    'Is the path clear?',
    'What is on my left?',
    'What is on my right?',
    'Describe my surroundings',
    'Repeat last alert',
    'Stop speaking',
  ],
);

const _ur = _Words(
  left: 'بائیں طرف',
  ahead: 'سامنے',
  right: 'دائیں طرف',
  critical: 'خبردار! {w} {n} ہے۔',
  mayBlock: 'سامنے {n} سے راستہ رکا ہو سکتا ہے۔',
  normal: '{w} {n} ہے۔',
  uncertain: 'میں اس چیز کو واضح طور پر پہچان نہیں پا رہا۔',
  detectionOff: 'ڈیٹیکشن بند ہے۔ پہلے ڈیٹیکشن شروع کریں۔',
  started: 'ڈیٹیکشن شروع ہو گئی۔',
  stopped: 'ڈیٹیکشن بند ہو گئی۔',
  paused: 'ڈیٹیکشن روک دی گئی۔',
  resumed: 'ڈیٹیکشن دوبارہ شروع۔',
  nothingToRepeat: 'ابھی دہرانے کے لیے کوئی الرٹ نہیں۔',
  notUnderstood: 'معاف کیجیے، میں سمجھ نہیں سکا۔ مثلاً پوچھیں: میرے سامنے کیا ہے؟',
  sample: 'یہ آواز کا نمونہ ہے۔ بائیں طرف کرسی ہے۔',
  obstacles: 'سامنے ممکنہ رکاوٹ: {x}۔',
  noKnownObstacle: 'مجھے سامنے کوئی پہچانی ہوئی رکاوٹ نظر نہیں آ رہی، لیکن میں راستہ صاف ہونے کی تصدیق نہیں کر سکتا۔ اپنی چھڑی استعمال کرتے رہیں۔',
  sep: '، ',
  end: '۔',
  capitalize: false,
  cameraPermission: 'کیمرے کی اجازت چاہیے۔ اسکرین دیکھیں۔',
  cameraUnavailable: 'کیمرہ شروع نہیں ہو سکا۔',
  detectionFailed: 'ایک خرابی کی وجہ سے ڈیٹیکشن بند ہو گئی۔',
  stoppedSpeaking: 'بولنا بند کر دیا۔',
  starting: 'ڈیٹیکشن شروع کر رہا ہوں۔',
  stopping: 'ڈیٹیکشن بند کر رہا ہوں۔',
  examples: [
    'میرے سامنے کیا ہے؟',
    'کیا راستہ صاف ہے؟',
    'میرے بائیں طرف کیا ہے؟',
    'میرے دائیں طرف کیا ہے؟',
    'آس پاس بتاؤ',
    'دوبارہ بتاؤ',
    'خاموش',
    'Mere saamne kya hai?',
  ],
);

const _es = _Words(
  left: 'a tu izquierda',
  ahead: 'delante',
  right: 'a tu derecha',
  critical: '¡Cuidado! {n} {w}.',
  mayBlock: 'Tu camino puede estar bloqueado delante: {n}.',
  normal: '{n} {w}.',
  uncertain: 'No puedo identificar claramente lo que hay ahí.',
  detectionOff: 'La detección está apagada. Inicia la detección primero.',
  started: 'Detección iniciada.',
  stopped: 'Detección detenida.',
  paused: 'Detección en pausa.',
  resumed: 'Detección reanudada.',
  nothingToRepeat: 'Todavía no hay ninguna alerta que repetir.',
  notUnderstood: 'Perdona, no te he entendido. Prueba: ¿qué hay delante de mí?',
  sample: 'Esta es una muestra de voz. Silla a tu izquierda.',
  obstacles: 'Posible obstáculo delante: {x}.',
  noKnownObstacle: 'No veo ningún obstáculo conocido delante, pero no puedo confirmar que el camino esté despejado. Sigue usando tu bastón.',
  cameraPermission: 'Se necesita permiso de cámara. Revisa la pantalla.',
  cameraUnavailable: 'No se pudo iniciar la cámara.',
  detectionFailed: 'La detección se detuvo por un error.',
  stoppedSpeaking: 'He dejado de hablar.',
  starting: 'Iniciando la detección.',
  stopping: 'Deteniendo la detección.',
  examples: [
    '¿Qué hay delante de mí?',
    '¿Está despejado el camino?',
    '¿Qué hay a mi izquierda?',
    '¿Qué hay a mi derecha?',
    'Describe lo que hay alrededor',
    'Repite la última alerta',
    'Silencio',
  ],
);

const _hi = _Words(
  left: 'बाईं तरफ़',
  ahead: 'सामने',
  right: 'दाईं तरफ़',
  critical: 'सावधान! {w} {n} है।',
  mayBlock: 'सामने {n} से रास्ता रुका हो सकता है।',
  normal: '{w} {n} है।',
  uncertain: 'मैं इस चीज़ को साफ़ तौर पर पहचान नहीं पा रहा।',
  detectionOff: 'डिटेक्शन बंद है। पहले डिटेक्शन शुरू करें।',
  started: 'डिटेक्शन शुरू हो गया।',
  stopped: 'डिटेक्शन बंद हो गया।',
  paused: 'डिटेक्शन रोक दिया गया।',
  resumed: 'डिटेक्शन फिर से शुरू।',
  nothingToRepeat: 'अभी दोहराने के लिए कोई अलर्ट नहीं है।',
  notUnderstood: 'माफ़ कीजिए, मैं समझ नहीं पाया। जैसे पूछें: मेरे सामने क्या है?',
  sample: 'यह आवाज़ का नमूना है। बाईं तरफ़ कुर्सी है।',
  obstacles: 'सामने संभावित रुकावट: {x}।',
  noKnownObstacle: 'मुझे सामने कोई पहचानी हुई रुकावट नहीं दिख रही, लेकिन मैं रास्ता साफ़ होने की पुष्टि नहीं कर सकता। अपनी छड़ी इस्तेमाल करते रहें।',
  end: '।',
  capitalize: false,
  cameraPermission: 'कैमरे की अनुमति चाहिए। स्क्रीन देखें।',
  cameraUnavailable: 'कैमरा शुरू नहीं हो सका।',
  detectionFailed: 'एक गड़बड़ी की वजह से डिटेक्शन बंद हो गया।',
  stoppedSpeaking: 'बोलना बंद कर दिया।',
  starting: 'डिटेक्शन शुरू कर रहा हूँ।',
  stopping: 'डिटेक्शन बंद कर रहा हूँ।',
  examples: [
    'मेरे सामने क्या है?',
    'क्या रास्ता साफ़ है?',
    'मेरे बाईं तरफ़ क्या है?',
    'मेरे दाईं तरफ़ क्या है?',
    'आसपास बताओ',
    'दोबारा बताओ',
    'चुप',
    'Mere saamne kya hai?',
  ],
);

/// Every sentence the app speaks, in each [VoiceLanguage] (native script, for
/// native TTS voices). Wording rules: never claim a path is clear, never give
/// a distance, and say "may" when the evidence is only box size.
class Phrases {
  const Phrases(this.language);
  final VoiceLanguage language;

  _Words get _w => switch (language) {
    VoiceLanguage.english => _en,
    VoiceLanguage.urdu => _ur,
    VoiceLanguage.spanish => _es,
    VoiceLanguage.hindi => _hi,
  };

  String name(String label) => labelIn(language.code, label);

  String _where(Direction d) => switch (d) {
    Direction.left => _w.left,
    Direction.center => _w.ahead,
    Direction.right => _w.right,
  };

  static final _sentenceStart = RegExp(r'(^|[.!?] |[¡¿])(\p{Ll})', unicode: true);

  /// Fills a template; in Latin-script languages every sentence starts with a capital.
  String _fill(String t, {String n = '', String w = '', String x = ''}) {
    final s = t.replaceAll('{n}', n).replaceAll('{w}', w).replaceAll('{x}', x);
    return _w.capitalize ? s.replaceAllMapped(_sentenceStart, (m) => '${m[1]}${m[2]!.toUpperCase()}') : s;
  }

  /// A single spoken alert for [d].
  String alert(Detection d) {
    final n = name(d.label);
    final w = _where(d.direction);
    return switch (d.level) {
      HazardLevel.critical => _fill(_w.critical, n: n, w: w),
      _ when d.mayBlockPath => _fill(_w.mayBlock, n: n),
      _ => _fill(_w.normal, n: n, w: w),
    };
  }

  String get uncertain => _w.uncertain;
  String get detectionOff => _w.detectionOff;
  String get started => _w.started;
  String get stopped => _w.stopped;
  String get paused => _w.paused;
  String get resumed => _w.resumed;
  String get nothingToRepeat => _w.nothingToRepeat;
  String get notUnderstood => _w.notUnderstood;
  String get sample => _w.sample;
  String get cameraPermission => _w.cameraPermission;
  String get cameraUnavailable => _w.cameraUnavailable;
  String get detectionFailed => _w.detectionFailed;
  String get stoppedSpeaking => _w.stoppedSpeaking;
  String get starting => _w.starting;
  String get stopping => _w.stopping;
  List<String> get examples => _w.examples;

  /// Answer for "what is ahead / left / right".
  String whatIs(Direction d, List<Detection> recent) {
    final names = _names(recent.where((x) => x.direction == d));
    if (names.isEmpty) return uncertain;
    return '${_cap(_where(d))}: ${names.join(_w.sep)}${_w.end}';
  }

  /// Never says the path is clear: absence of a detection is not evidence of safety.
  String pathCheck(List<Detection> recent) {
    final names = _names(recent.where((x) => x.inPath));
    return names.isEmpty ? _w.noKnownObstacle : _fill(_w.obstacles, x: names.join(_w.sep));
  }

  String describe(List<Detection> recent) {
    final parts = <String>[];
    for (final d in Direction.values) {
      final names = _names(recent.where((x) => x.direction == d));
      if (names.isNotEmpty) parts.add('${_cap(_where(d))}: ${names.join(_w.sep)}');
    }
    if (parts.isEmpty) return uncertain;
    return '${parts.join('${_w.end} ')}${_w.end}';
  }

  List<String> _names(Iterable<Detection> ds) => {for (final d in ds) name(d.label)}.toList();

  String _cap(String s) => !_w.capitalize || s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}
