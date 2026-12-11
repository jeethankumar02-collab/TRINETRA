import 'package:http/http.dart' as http;

import '../../../shared/models/assistant_response.dart';

/// Service interface for AI-based scene understanding (e.g., Gemini API).
///
/// Assigned to: Member 3 (OCR and Scene Understanding).
///
/// IMPORTANT: Never hardcode API keys in source code. Inject configuration via
/// `--dart-define` or a secure backend proxy.
class SceneService {
  final http.Client _httpClient;

  SceneService({http.Client? httpClient})
      : _httpClient = httpClient ?? http.Client();

  /// Generates a natural-language description of the scene at [imagePath].
  ///
  /// TODO(member-3): Encode the captured image and call the configured
  /// Gemini / backend endpoint using an environment-injected API key.
  Future<AssistantResponse> describeScene(String imagePath) async {
    return AssistantResponse.failure(
      message: 'Scene understanding is not configured yet.',
      feature: 'scene_understanding',
      metadata: {'imagePath': imagePath},
    );
  }

  void dispose() {
    _httpClient.close();
  }
}
