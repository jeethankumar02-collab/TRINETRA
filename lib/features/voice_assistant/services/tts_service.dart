import 'package:flutter_tts/flutter_tts.dart';

import '../../../core/utils/error_handler.dart';

/// Text-to-speech service using `flutter_tts`.
///
/// Assigned to: Member 4 (Voice Assistant and Navigation).
class TtsService {
  final FlutterTts _flutterTts = FlutterTts();
  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;

  /// Configures default language, speech rate, and pitch.
  Future<void> initialize({
    String language = 'en-US',
    double speechRate = 0.5,
    double pitch = 1.0,
  }) async {
    if (_isInitialized) return;

    try {
      await _flutterTts.setLanguage(language);
      await _flutterTts.setSpeechRate(speechRate);
      await _flutterTts.setPitch(pitch);
      await _flutterTts.awaitSpeakCompletion(true);
      _isInitialized = true;
    } catch (error, stackTrace) {
      ErrorHandler.handle(
        error,
        stackTrace: stackTrace,
        context: 'initializing text-to-speech',
      );
    }
  }

  /// Speaks [text] aloud, interrupting any active utterance.
  Future<void> speak(String text) async {
    if (text.trim().isEmpty) return;

    try {
      if (!_isInitialized) {
        await initialize();
      }
      await _flutterTts.stop();
      await _flutterTts.speak(text);
    } catch (error, stackTrace) {
      ErrorHandler.handle(
        error,
        stackTrace: stackTrace,
        context: 'speaking text',
      );
    }
  }

  /// Stops any active speech output.
  Future<void> stop() async {
    try {
      await _flutterTts.stop();
    } catch (error, stackTrace) {
      ErrorHandler.handle(
        error,
        stackTrace: stackTrace,
        context: 'stopping speech',
      );
    }
  }

  void dispose() {
    _flutterTts.stop();
  }
}
