import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../core/utils/error_handler.dart';

/// Reusable service managing camera permissions, lifecycle, and image capture.
class CameraService extends ChangeNotifier {
  CameraController? _controller;
  List<CameraDescription> _cameras = const [];
  bool _isInitialized = false;
  bool _isInitializing = false;
  bool _hasPermission = false;
  String? _errorMessage;

  CameraController? get controller => _controller;
  bool get isInitialized => _isInitialized;
  bool get isInitializing => _isInitializing;
  bool get hasPermission => _hasPermission;
  String? get errorMessage => _errorMessage;

  /// Requests camera permission and initializes the primary back camera.
  Future<void> initialize() async {
    if (_isInitializing || _isInitialized) return;

    _isInitializing = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final status = await Permission.camera.request();
      _hasPermission = status.isGranted;

      if (!_hasPermission) {
        _errorMessage = status.isPermanentlyDenied
            ? 'Camera permission permanently denied. Please enable it in Settings.'
            : 'Camera permission is required to use VisionAssist.';
        return;
      }

      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        _errorMessage = 'No camera found on this device.';
        return;
      }

      final backCamera = _cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.back,
        orElse: () => _cameras.first,
      );

      final controller = CameraController(
        backCamera,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      await controller.initialize();
      _controller = controller;
      _isInitialized = true;
    } catch (error, stackTrace) {
      _errorMessage = ErrorHandler.handle(
        error,
        stackTrace: stackTrace,
        context: 'initializing camera',
      );
      _isInitialized = false;
    } finally {
      _isInitializing = false;
      notifyListeners();
    }
  }

  /// Captures a still image and returns the resulting [XFile], or null on failure.
  Future<XFile?> captureImage() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) {
      _errorMessage = 'Camera is not ready yet.';
      notifyListeners();
      return null;
    }

    if (controller.value.isTakingPicture) {
      return null;
    }

    try {
      return await controller.takePicture();
    } catch (error, stackTrace) {
      _errorMessage = ErrorHandler.handle(
        error,
        stackTrace: stackTrace,
        context: 'capturing image',
      );
      notifyListeners();
      return null;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _controller = null;
    _isInitialized = false;
    super.dispose();
  }
}
