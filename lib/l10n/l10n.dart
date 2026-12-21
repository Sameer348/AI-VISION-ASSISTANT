import 'package:flutter/widgets.dart';

import '../features/detection/detection_controller.dart';
import '../services/ai/detection.dart';
import '../services/ai/labels.dart';
import '../services/storage/settings_service.dart';
import 'gen/app_localizations.dart';

export 'gen/app_localizations.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// UI names for model and settings enums, which stay language-neutral in code.
extension L10nNames on AppLocalizations {
  String direction(Direction d) => switch (d) {
    Direction.left => dirLeft,
    Direction.center => dirAhead,
    Direction.right => dirRight,
  };

  String category(HazardCategory c) => switch (c) {
    HazardCategory.vehicle => catVehicle,
    HazardCategory.person => catPerson,
    HazardCategory.animal => catAnimal,
    HazardCategory.obstacle => catObstacle,
    HazardCategory.trafficControl => catTraffic,
    HazardCategory.object => catObject,
  };

  String level(HazardLevel l) => switch (l) {
    HazardLevel.critical => levelHigh,
    HazardLevel.caution => levelCaution,
    HazardLevel.info => levelInfo,
  };

  String problem(DetectionProblem p) => switch (p) {
    DetectionProblem.cameraPermissionDenied => problemCameraDenied,
    DetectionProblem.cameraPermissionBlocked => problemCameraBlocked,
    DetectionProblem.cameraRestricted => problemCameraRestricted,
    DetectionProblem.noCamera => problemNoCamera,
    DetectionProblem.modelMissing => problemModelMissing,
    DetectionProblem.detectionFailed => problemDetectionFailed,
  };

  String frequencyName(AnnouncementFrequency f) => switch (f) {
    AnnouncementFrequency.low => freqLow,
    AnnouncementFrequency.normal => freqNormal,
    AnnouncementFrequency.high => freqHigh,
  };

  String sensitivityName(AlertSensitivity s) => switch (s) {
    AlertSensitivity.low => sensLow,
    AlertSensitivity.normal => sensNormal,
    AlertSensitivity.high => sensHigh,
  };

  String greeting(DateTime now) => switch (now.hour) {
    >= 5 && < 12 => greetingMorning,
    >= 12 && < 17 => greetingAfternoon,
    _ => greetingEvening,
  };
}

extension L10nObjects on AppLocalizations {
  /// A model label (e.g. "chair") in the UI language.
  String object(String label) {
    final name = labelIn(localeName.split('_').first, label);
    return name[0].toUpperCase() + name.substring(1);
  }

  String ago(Duration d) => d.inSeconds < 60
      ? secondsAgo(d.inSeconds)
      : d.inMinutes < 60
      ? minutesAgo(d.inMinutes)
      : hoursAgo(d.inHours);
}
