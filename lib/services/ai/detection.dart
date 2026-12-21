import 'dart:ui' show Rect;

/// Horizontal position of an object in the upright camera image.
enum Direction {
  left,
  center,
  right;

  /// Splits the frame into equal thirds by the box's horizontal centre.
  static Direction fromBox(Rect box) {
    final x = box.center.dx;
    if (x < 1 / 3) return Direction.left;
    if (x > 2 / 3) return Direction.right;
    return Direction.center;
  }
}

enum HazardLevel { info, caution, critical }

/// What kind of thing a label is, which drives how urgently it is announced.
enum HazardCategory { vehicle, person, animal, obstacle, trafficControl, object }

/// One object found by the model in a single frame.
/// [box] is normalised (0..1) in the upright (portrait) image.
class Detection {
  const Detection({required this.label, required this.score, required this.box});

  final String label;
  final double score;
  final Rect box;

  Direction get direction => Direction.fromBox(box);
  double get area => (box.width * box.height).clamp(0.0, 1.0);
  HazardCategory get category => categoryOf(label);

  /// Whether the box covers part of the middle third, i.e. the walking path.
  bool get inPath => box.left < 2 / 3 && box.right > 1 / 3;

  /// Box size is used only to rank urgency ("large in view"), never to state a distance.
  HazardLevel get level {
    final big = inPath && area >= _bigArea[category]!;
    return switch (category) {
      HazardCategory.vehicle => big ? HazardLevel.critical : HazardLevel.caution,
      HazardCategory.animal => inPath ? HazardLevel.caution : HazardLevel.info,
      HazardCategory.person || HazardCategory.obstacle => big ? HazardLevel.caution : HazardLevel.info,
      HazardCategory.trafficControl || HazardCategory.object => HazardLevel.info,
    };
  }

  /// "Path may be blocked" only for large things in the middle of the frame.
  bool get mayBlockPath =>
      inPath && area >= 0.2 && (category == HazardCategory.obstacle || category == HazardCategory.person);

  static const _bigArea = {
    HazardCategory.vehicle: 0.15,
    HazardCategory.animal: 0.15,
    HazardCategory.person: 0.25,
    HazardCategory.obstacle: 0.2,
    HazardCategory.trafficControl: 1.1,
    HazardCategory.object: 1.1,
  };

  @override
  String toString() => 'Detection($label ${(score * 100).round()}% ${direction.name})';
}

HazardCategory categoryOf(String label) => switch (label) {
  'car' || 'bus' || 'truck' || 'motorcycle' || 'bicycle' || 'train' => HazardCategory.vehicle,
  'person' => HazardCategory.person,
  'dog' ||
  'horse' ||
  'cow' ||
  'sheep' ||
  'cat' ||
  'elephant' ||
  'bear' ||
  'zebra' ||
  'giraffe' ||
  'bird' => HazardCategory.animal,
  'chair' ||
  'couch' ||
  'bench' ||
  'dining table' ||
  'bed' ||
  'potted plant' ||
  'fire hydrant' ||
  'suitcase' ||
  'toilet' ||
  'refrigerator' ||
  'parking meter' ||
  'sink' ||
  'oven' => HazardCategory.obstacle,
  'traffic light' || 'stop sign' => HazardCategory.trafficControl,
  _ => HazardCategory.object,
};

/// Labels relevant to walking safely. With Smart Detection on, only these are announced.
bool isNavigationRelevant(String label) => categoryOf(label) != HazardCategory.object;
