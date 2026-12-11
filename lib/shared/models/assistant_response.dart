/// Standardized response model shared across VisionAssist features.
///
/// Allows Object Detection, OCR, Scene Understanding, Navigation, and Voice
/// Assistant modules to return uniform results to the UI and TTS layers.
class AssistantResponse {
  final bool success;
  final String message;
  final String feature;
  final DateTime timestamp;
  final Map<String, dynamic>? metadata;

  AssistantResponse({
    required this.success,
    required this.message,
    required this.feature,
    DateTime? timestamp,
    this.metadata,
  }) : timestamp = timestamp ?? DateTime.now();

  factory AssistantResponse.success({
    required String message,
    required String feature,
    Map<String, dynamic>? metadata,
  }) {
    return AssistantResponse(
      success: true,
      message: message,
      feature: feature,
      metadata: metadata,
    );
  }

  factory AssistantResponse.failure({
    required String message,
    required String feature,
    Map<String, dynamic>? metadata,
  }) {
    return AssistantResponse(
      success: false,
      message: message,
      feature: feature,
      metadata: metadata,
    );
  }
}
