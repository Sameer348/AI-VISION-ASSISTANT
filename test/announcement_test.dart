import 'dart:ui';

import 'package:ai_vision_assistant/services/ai/detection.dart';
import 'package:ai_vision_assistant/services/announcements/announcement_manager.dart';
import 'package:ai_vision_assistant/services/announcements/phrases.dart';
import 'package:ai_vision_assistant/services/speech/command_parser.dart';
import 'package:ai_vision_assistant/services/storage/settings_service.dart';
import 'package:flutter_test/flutter_test.dart';

Detection det(String label, double l, double t, double r, double b, {double score = 0.9}) =>
    Detection(label: label, score: score, box: Rect.fromLTRB(l, t, r, b));

final chairLeft = det('chair', 0.0, 0.4, 0.25, 0.6);
final personRight = det('person', 0.75, 0.3, 0.95, 0.9);
final bigCarAhead = det('car', 0.25, 0.2, 0.8, 0.8);

void main() {
  late AnnouncementManager m;
  var t = DateTime(2026);
  Announcement? frame(List<Detection> ds, [Duration step = const Duration(milliseconds: 400)]) {
    t = t.add(step);
    return m.consider(ds, t);
  }

  setUp(() {
    t = DateTime(2026);
    m = AnnouncementManager(settings: const AppSettings(language: VoiceLanguage.english));
  });

  group('AnnouncementManager', () {
    test('needs two consecutive frames before speaking (filters one-frame flicker)', () {
      expect(frame([chairLeft]), isNull);
      expect(frame([chairLeft])?.text, 'Chair on your left.');
    });

    test('a flicker that disappears resets the count', () {
      frame([chairLeft]);
      frame([]);
      expect(frame([chairLeft]), isNull);
    });

    test('suppresses repeating the same object and direction within the window', () {
      frame([chairLeft]);
      expect(frame([chairLeft]), isNotNull);
      for (var i = 0; i < 10; i++) {
        expect(frame([chairLeft]), isNull, reason: 'frame $i');
      }
      expect(frame([chairLeft], const Duration(seconds: 7)), isNotNull);
    });

    test('same object in a new direction is a new event', () {
      frame([chairLeft]);
      frame([chairLeft]);
      final moved = det('chair', 0.4, 0.4, 0.6, 0.6);
      frame([moved], const Duration(seconds: 3));
      expect(frame([moved])?.text, 'Chair ahead.');
    });

    test('most urgent object wins, and critical alerts interrupt', () {
      frame([chairLeft, bigCarAhead]);
      final a = frame([chairLeft, bigCarAhead])!;
      expect(a.text, 'Caution! Car ahead.');
      expect(a.interrupts, isTrue);
      expect(a.level, HazardLevel.critical);
    });

    test('critical alerts bypass the minimum gap; normal ones wait for it', () {
      frame([chairLeft]);
      frame([chairLeft]); // spoken
      frame([personRight], const Duration(milliseconds: 100));
      expect(frame([personRight], const Duration(milliseconds: 100)), isNull, reason: 'inside min gap');
      frame([bigCarAhead], const Duration(milliseconds: 100));
      expect(frame([bigCarAhead], const Duration(milliseconds: 100))?.level, HazardLevel.critical);
    });

    test('confidence below the sensitivity threshold is ignored', () {
      final weak = det('person', 0.75, 0.3, 0.95, 0.9, score: 0.45);
      frame([weak]);
      expect(frame([weak]), isNull);
      m.settings = m.settings.copyWith(sensitivity: AlertSensitivity.high);
      frame([weak]);
      expect(frame([weak]), isNotNull);
    });

    test('smart detection skips everyday objects; off announces them', () {
      final cup = det('cup', 0.4, 0.4, 0.5, 0.5);
      frame([cup]);
      expect(frame([cup]), isNull);
      m.settings = m.settings.copyWith(smartDetection: false);
      expect(frame([cup])?.text, 'Cup ahead.');
    });

    test('large obstacle in the path is phrased as a possible block, never as distance', () {
      final chair = det('chair', 0.25, 0.3, 0.75, 0.8);
      frame([chair]);
      final text = frame([chair])!.text;
      expect(text, 'Your path may be blocked by a chair ahead.');
      expect(text, isNot(contains('meter')));
    });
  });

  group('Phrases', () {
    const en = Phrases(VoiceLanguage.english);
    const ur = Phrases(VoiceLanguage.urdu);

    test('Urdu alerts use Urdu words and direction', () {
      expect(ur.alert(chairLeft), 'بائیں طرف کرسی ہے۔');
      expect(ur.alert(bigCarAhead), 'خبردار! سامنے گاڑی ہے۔');
    });

    test('never claims the path is clear', () {
      // It may say it *can't confirm* the path is clear, but never asserts it.
      expect(en.pathCheck(const []).toLowerCase(), isNot(startsWith('the path is clear')));
      expect(ur.pathCheck(const []), contains('تصدیق نہیں کر سکتا'));
      expect(en.pathCheck(const []), contains("can't confirm the path is clear"));
      expect(en.pathCheck([bigCarAhead]), 'Possible obstacle ahead: car.');
    });

    test('nothing seen gives the uncertainty phrase, not an invented answer', () {
      expect(en.whatIs(Direction.left, const []), en.uncertain);
      expect(en.describe(const []), en.uncertain);
    });

    test('describe groups by direction', () {
      expect(en.describe([chairLeft, personRight]), 'On your left: chair. On your right: person.');
    });
  });

  group('parseCommand', () {
    final cases = {
      'Mere saamne kya hai?': VoiceIntent.whatAhead,
      'What is in front of me?': VoiceIntent.whatAhead,
      'Kya raasta clear hai?': VoiceIntent.pathCheck,
      'Kya mere raste mein koi rukawat hai?': VoiceIntent.pathCheck,
      'Is there an obstacle ahead?': VoiceIntent.pathCheck,
      'Mere left side par kya hai?': VoiceIntent.whatLeft,
      'What is on my right?': VoiceIntent.whatRight,
      'Mere right side par kya hai': VoiceIntent.whatRight,
      'Describe my surroundings.': VoiceIntent.describe,
      'Aas paas kya ho raha hai?': VoiceIntent.describe,
      'Stop speaking.': VoiceIntent.stopSpeaking,
      'stop': VoiceIntent.stopSpeaking,
      'Repeat last alert.': VoiceIntent.repeatLast,
      'Start detection': VoiceIntent.startDetection,
      'Stop the camera': VoiceIntent.stopDetection,
      'میرے سامنے کیا ہے؟': VoiceIntent.whatAhead,
      'کیا راستہ صاف ہے؟': VoiceIntent.pathCheck,
      'میرے بائیں طرف کیا ہے': VoiceIntent.whatLeft,
      'آس پاس کیا ہو رہا ہے': VoiceIntent.describe,
      'What time is it?': VoiceIntent.unknown,
      'Alright': VoiceIntent.unknown,
    };
    for (final MapEntry(key: text, value: intent) in cases.entries) {
      test('"$text" -> ${intent.name}', () => expect(parseCommand(text), intent));
    }
  });

  group('every voice language', () {
    final car = Detection(label: 'car', score: 0.9, box: const Rect.fromLTRB(0.3, 0.2, 0.7, 0.9));
    final chair = Detection(label: 'chair', score: 0.9, box: const Rect.fromLTRB(0.0, 0.4, 0.2, 0.6));

    for (final lang in VoiceLanguage.values) {
      final p = Phrases(lang);
      test('${lang.name}: every example command is understood', () {
        for (final e in p.examples) {
          expect(parseCommand(e), isNot(VoiceIntent.unknown), reason: e);
        }
        // the assistant's Stop/Repeat buttons look these up by intent
        expect(p.examples.map(parseCommand), containsAll([VoiceIntent.stopSpeaking, VoiceIntent.repeatLast]));
      });

      test('${lang.name}: sentences are filled, translated and never claim a clear path', () {
        final all = [
          p.alert(car),
          p.alert(chair),
          p.pathCheck([]),
          p.pathCheck([car]),
          p.describe([car, chair]),
        ];
        for (final t in all) {
          expect(t, isNot(contains('{')), reason: t);
        }
        if (lang != VoiceLanguage.english) expect(p.alert(chair), isNot(contains('chair')));
        expect(p.pathCheck([]), isNot(p.uncertain));
      });
    }

    test('English and Spanish start sentences with a capital', () {
      expect(const Phrases(VoiceLanguage.english).alert(car), 'Caution! Car ahead.');
      expect(const Phrases(VoiceLanguage.spanish).alert(car), '¡Cuidado! Coche delante.');
      expect(const Phrases(VoiceLanguage.spanish).alert(chair), 'Silla a tu izquierda.');
      expect(const Phrases(VoiceLanguage.hindi).alert(chair), 'बाईं तरफ़ कुर्सी है।');
    });

    const more = {
      '¿Qué hay delante de mí?': VoiceIntent.whatAhead,
      '¿Qué hay a mi derecha?': VoiceIntent.whatRight,
      'Inicia la detección': VoiceIntent.startDetection,
      'Para la detección': VoiceIntent.stopDetection,
      'Silencio': VoiceIntent.stopSpeaking,
      'मेरे सामने क्या है?': VoiceIntent.whatAhead,
      'क्या रास्ता साफ़ है?': VoiceIntent.pathCheck,
      'डिटेक्शन बंद करो': VoiceIntent.stopDetection,
      'कैमरा शुरू करो': VoiceIntent.startDetection,
      'चुप': VoiceIntent.stopSpeaking,
    };
    for (final MapEntry(key: text, value: intent) in more.entries) {
      test('"$text" -> ${intent.name}', () => expect(parseCommand(text), intent));
    }
  });
}
