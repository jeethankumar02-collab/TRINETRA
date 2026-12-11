import 'package:tflite_flutter/tflite_flutter.dart';

import '../../../core/utils/error_handler.dart';
import '../models/detected_object.dart';

/// Service interface for real-time object detection using TFLite / YOLO.
///
/// Assigned to: Member 2 (Object Detection).
class ObjectDetectionService {
  Interpreter? _interpreter;
  bool _isModelLoaded = false;

  bool get isModelLoaded => _isModelLoaded;

  /// Loads the TFLite object detection model from `assets/models/`.
  ///
  /// TODO(member-2): Add the `.tflite` model and labels file to `assets/models/`
  /// and configure model input/output tensor shapes.
  Future<bool> loadModel({String modelAssetPath = 'assets/models/yolo.tflite'}) async {
    try {
      _interpreter = await Interpreter.fromAsset(modelAssetPath);
      _isModelLoaded = true;
      return true;
    } catch (error, stackTrace) {
      ErrorHandler.handle(error, stackTrace: stackTrace, context: 'loading TFLite model');
      _isModelLoaded = false;
      return false;
    }
  }

  /// Runs object detection on an image file at [imagePath].
  ///
  /// TODO(member-2): Implement image preprocessing, TFLite inference,
  /// and post-processing (NMS) to return [DetectedObject] results.
  Future<List<DetectedObject>> detectFromImagePath(String imagePath) async {
    if (!_isModelLoaded || _interpreter == null) {
      return const [];
    }
    // TODO(member-2): Run inference with _interpreter and return parsed detections.
    return const [];
  }

  /// Releases TFLite interpreter resources.
  void dispose() {
    _interpreter?.close();
    _interpreter = null;
    _isModelLoaded = false;
  }
}
