import '../models/detected_object.dart';

/// Spatial zone relative to the user's field of view.
enum ObstacleZone { left, center, right }

/// Classifies detected objects into left, center, or right zones.
///
/// Assigned to: Member 2 (Object Detection).
class ObstacleClassifier {
  ObstacleClassifier._();

  /// Determines which horizontal zone an object occupies.
  ///
  /// Expects normalized coordinates where `0.0 <= centerX <= 1.0`,
  /// or provide [frameWidth] if using pixel coordinates.
  static ObstacleZone classifyZone(
    DetectedObject object, {
    double frameWidth = 1.0,
  }) {
    final normalizedX = frameWidth > 0 ? object.centerX / frameWidth : 0.5;
    if (normalizedX < 0.33) {
      return ObstacleZone.left;
    }
    if (normalizedX > 0.66) {
      return ObstacleZone.right;
    }
    return ObstacleZone.center;
  }

  // TODO(member-2): Add proximity estimation and obstacle priority filtering.
}
