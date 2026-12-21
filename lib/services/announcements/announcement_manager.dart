import '../ai/detection.dart';
import '../storage/settings_service.dart';
import 'phrases.dart';

class Announcement {
  const Announcement({required this.text, required this.level, required this.detection, required this.at});
  final String text;
  final HazardLevel level;
  final Detection detection;
  final DateTime at;

  /// Critical alerts cut off whatever is being spoken.
  bool get interrupts => level == HazardLevel.critical;
}

/// Decides what (if anything) to say for each processed frame.
///
/// - Confidence threshold from [AlertSensitivity].
/// - An object must appear in 2 consecutive frames before it is announced,
///   which filters single-frame false positives.
/// - The same object+direction is not repeated within the frequency window.
/// - A minimum gap between any two announcements, except critical alerts.
/// - Smart Detection: only navigation-relevant objects are announced.
/// - The most urgent candidate wins; ties go to the larger (more prominent) box.
class AnnouncementManager {
  AnnouncementManager({required this.settings});

  AppSettings settings;

  /// The language the phone can actually speak (a missing TTS voice falls back
  /// to English); alerts must be written in it or the voice reads gibberish.
  VoiceLanguage? voice;

  static const requiredHits = 2;
  static const criticalRepeat = Duration(seconds: 3);

  final _lastSaid = <String, DateTime>{};
  final _hits = <String, int>{};
  DateTime? _lastAnnouncementAt;
  Announcement? last;

  Announcement? consider(List<Detection> detections, DateTime now) {
    final confident = detections.where((d) => d.score >= settings.sensitivity.minConfidence);
    final seen = <String, Detection>{};
    for (final d in confident) {
      seen.putIfAbsent(_key(d), () => d); // detections are sorted by score
    }
    // Track consecutive-frame hits; anything not seen this frame resets.
    _hits.removeWhere((k, _) => !seen.containsKey(k));
    for (final k in seen.keys) {
      _hits[k] = (_hits[k] ?? 0) + 1;
    }

    Detection? best;
    for (final MapEntry(key: k, value: d) in seen.entries) {
      if (_hits[k]! < requiredHits) continue;
      if (settings.smartDetection && !isNavigationRelevant(d.label)) continue;
      final said = _lastSaid[k];
      final repeatAfter = d.level == HazardLevel.critical ? criticalRepeat : settings.frequency.repeatAfter;
      if (said != null && now.difference(said) < repeatAfter) continue;
      if (best == null || _rank(d) > _rank(best)) best = d;
    }
    if (best == null) return null;

    final gapOk = _lastAnnouncementAt == null || now.difference(_lastAnnouncementAt!) >= settings.frequency.minGap;
    if (!gapOk && best.level != HazardLevel.critical) return null;

    _lastSaid[_key(best)] = now;
    _lastAnnouncementAt = now;
    return last = Announcement(
      text: Phrases(voice ?? settings.language).alert(best),
      level: best.level,
      detection: best,
      at: now,
    );
  }

  void reset() {
    _lastSaid.clear();
    _hits.clear();
    _lastAnnouncementAt = null;
    last = null;
  }

  static String _key(Detection d) => '${d.label}|${d.direction.name}';
  static double _rank(Detection d) => d.level.index * 10 + (d.mayBlockPath ? 5 : 0) + d.area;
}
