import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../../../core/utils/error_handler.dart';

/// Speech recognition service using `speech_to_text`.
///
/// Assigned to: Member 4 (Voice Assistant and Navigation).
class SpeechService {
  final SpeechToText _speechToText = SpeechToText();
  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;
  bool get isListening => _speechToText.isListening;

  /// Requests microphone permission and initializes speech recognition.
  Future<bool> initialize() async {
    if (_isInitialized) return true;

    try {
      final status = await Permission.microphone.request();
      if (!status.isGranted) {
        return false;
      }

      _isInitialized = await _speechToText.initialize();
      return _isInitialized;
    } catch (error, stackTrace) {
      ErrorHandler.handle(
        error,
        stackTrace: stackTrace,
        context: 'initializing speech recognition',
      );
      return false;
    }
  }

  /// Starts listening for voice commands and invokes [onResult] with recognized text.
  Future<void> startListening({
    required void Function(String recognizedWords) onResult,
  }) async {
    if (!_isInitialized) {
      final ready = await initialize();
      if (!ready) return;
    }

    try {
      await _speechToText.listen(
        onResult: (result) {
          if (result.finalResult && result.recognizedWords.isNotEmpty) {
            onResult(result.recognizedWords);
          }
        },
      );
    } catch (error, stackTrace) {
      ErrorHandler.handle(
        error,
        stackTrace: stackTrace,
        context: 'listening for speech',
      );
    }
  }

  /// Stops listening for speech.
  Future<void> stopListening() async {
    if (!_speechToText.isListening) return;
    await _speechToText.stop();
  }

  void dispose() {
    _speechToText.cancel();
  }
}
