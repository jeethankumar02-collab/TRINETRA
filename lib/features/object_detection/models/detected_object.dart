/// Bounding box and classification result for a detected object.
class DetectedObject {
  final String label;
  final double confidence;
  final double left;
  final double top;
  final double right;
  final double bottom;

  const DetectedObject({
    required this.label,
    required this.confidence,
    required this.left,
    required this.top,
    required this.right,
    required this.bottom,
  });

  /// Horizontal center in normalized (0.0 - 1.0) or pixel coordinates.
  double get centerX => (left + right) / 2;

  /// Vertical center in normalized (0.0 - 1.0) or pixel coordinates.
  double get centerY => (top + bottom) / 2;

  double get width => right - left;
  double get height => bottom - top;
}
