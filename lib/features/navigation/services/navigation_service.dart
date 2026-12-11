import '../../../shared/models/assistant_response.dart';
import '../../object_detection/models/detected_object.dart';
import '../../object_detection/utils/obstacle_classifier.dart';

/// Service for generating directional navigation guidance from detected obstacles.
///
/// Assigned to: Member 4 (Voice Assistant and Navigation).
class NavigationService {
  /// Generates spoken guidance from a list of [detectedObjects].
  ///
  /// TODO(member-4): Combine obstacle zones, distance estimates, and safe-path
  /// heuristics to produce actionable directional guidance.
  AssistantResponse evaluatePath(List<DetectedObject> detectedObjects) {
    if (detectedObjects.isEmpty) {
      return AssistantResponse.success(
        message: 'Path appears clear ahead.',
        feature: 'navigation',
      );
    }

    final zones = detectedObjects
        .map((obj) => ObstacleClassifier.classifyZone(obj).name)
        .toSet()
        .join(', ');

    return AssistantResponse.success(
      message: 'Obstacles detected in zones: $zones.',
      feature: 'navigation',
      metadata: {'objectCount': detectedObjects.length},
    );
  }
}
