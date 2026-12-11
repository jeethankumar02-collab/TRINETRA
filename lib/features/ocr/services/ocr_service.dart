import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

import '../../../core/utils/error_handler.dart';
import '../../../shared/models/assistant_response.dart';

/// Service for extracting printed text from camera images using Google ML Kit.
///
/// Assigned to: Member 3 (OCR and Scene Understanding).
class OcrService {
  final TextRecognizer _textRecognizer = TextRecognizer(
    script: TextRecognitionScript.latin,
  );

  /// Recognizes text from an image stored at [imagePath].
  Future<AssistantResponse> recognizeText(String imagePath) async {
    try {
      final inputImage = InputImage.fromFilePath(imagePath);
      final recognizedText = await _textRecognizer.processImage(inputImage);
      final text = recognizedText.text.trim();

      if (text.isEmpty) {
        return AssistantResponse.success(
          message: 'No readable text was detected in the image.',
          feature: 'ocr',
        );
      }

      return AssistantResponse.success(
        message: text,
        feature: 'ocr',
        metadata: {'blockCount': recognizedText.blocks.length},
      );
    } catch (error, stackTrace) {
      final message = ErrorHandler.handle(
        error,
        stackTrace: stackTrace,
        context: 'reading text',
      );
      return AssistantResponse.failure(
        message: message,
        feature: 'ocr',
      );
    }
  }

  /// Releases ML Kit text recognizer resources.
  Future<void> dispose() async {
    await _textRecognizer.close();
  }
}
