enum VoiceIntent {
  stopSpeaking,
  repeatLast,
  stopDetection,
  startDetection,
  whatLeft,
  whatRight,
  pathCheck,
  whatAhead,
  describe,
  unknown,
}

/// Maps a recognised sentence (English, Roman Urdu/Hindi, Urdu, Hindi or Spanish) to an intent.
/// Order matters: more specific intents are checked first, e.g. "is there an
/// obstacle ahead" is a path check, not "what is ahead".
VoiceIntent parseCommand(String text) {
  final t = ' ${text.toLowerCase().replaceAll(RegExp(r'[?.!,¿¡؟،۔।]'), ' ').replaceAll(RegExp(r'\s+'), ' ').trim()} ';
  bool has(List<String> words) => words.any((w) => t.contains(w));

  if (t.trim() == 'stop' ||
      has([
        ' stop speaking',
        ' be quiet',
        ' quiet',
        ' chup',
        ' khamosh',
        ' bas karo',
        'خاموش',
        'چپ',
        'بس کرو',
        ' shut up',
        ' silencio',
        ' calla',
        ' para de hablar',
        'चुप',
        'ख़ामोश',
        'खामोश',
        'बस करो',
      ])) {
    return VoiceIntent.stopSpeaking;
  }
  if (has([
    ' repeat',
    ' again',
    ' dobara',
    ' dubara',
    ' phir se',
    'دوبارہ',
    'پھر سے',
    'دہرا',
    ' repite',
    ' repetir',
    ' otra vez',
    'दोबारा',
    'फिर से',
    'दोहरा',
  ])) {
    return VoiceIntent.repeatLast;
  }
  final mentionsDetection = has([
    ' detection',
    ' camera',
    ' monitoring',
    ' scan',
    'ڈیٹیکشن',
    'کیمرہ',
    'کیمرا',
    ' detección',
    ' deteccion',
    ' cámara',
    ' camara',
    'डिटेक्शन',
    'कैमरा',
  ]);
  if (mentionsDetection &&
      has([' stop', ' band', ' off', ' end', 'بند', ' para', ' detén', ' deten', ' apaga', 'बंद'])) {
    return VoiceIntent.stopDetection;
  }
  if (mentionsDetection &&
      has([' start', ' shuru', ' begin', ' on ', 'شروع', ' inicia', ' empieza', ' enciende', 'शुरू'])) {
    return VoiceIntent.startDetection;
  }
  if (has([
    ' left',
    ' baen',
    ' bayen',
    ' baayen',
    ' baein',
    'بائیں',
    'بائی',
    ' izquierda',
    'बाईं',
    'बाएं',
    'बाएँ',
    'बायें',
  ])) {
    return VoiceIntent.whatLeft;
  }
  if (has([
    ' right',
    ' daen',
    ' dayen',
    ' daayen',
    ' daein',
    'دائیں',
    'دائی',
    ' derecha',
    'दाईं',
    'दाएं',
    'दाएँ',
    'दायें',
  ])) {
    return VoiceIntent.whatRight;
  }
  if (has([
    ' clear',
    ' obstacle',
    ' blocked',
    ' safe to',
    ' rukawat',
    ' rukaawat',
    ' raasta',
    ' rasta',
    ' raste',
    ' raaste',
    'راستے',
    'راستہ',
    'رکاوٹ',
    ' despejado',
    ' obstáculo',
    ' obstaculo',
    ' camino',
    'रास्ता',
    'रास्ते',
    'रुकावट',
  ])) {
    return VoiceIntent.pathCheck;
  }
  if (has([
    ' front',
    ' ahead',
    ' saamne',
    ' samne',
    ' samnay',
    'سامنے',
    'آگے',
    ' aage',
    ' delante',
    ' enfrente',
    ' frente',
    'सामने',
    'आगे',
  ])) {
    return VoiceIntent.whatAhead;
  }
  if (has([
    ' describe',
    ' surround',
    ' around',
    ' aas paas',
    ' aaspaas',
    ' ird gird',
    'آس پاس',
    'ارد گرد',
    ' kya ho raha',
    ' what do you see',
    ' alrededor',
    ' qué ves',
    ' que ves',
    'आस पास',
    'आसपास',
    'चारों ओर',
  ])) {
    return VoiceIntent.describe;
  }
  return VoiceIntent.unknown;
}
