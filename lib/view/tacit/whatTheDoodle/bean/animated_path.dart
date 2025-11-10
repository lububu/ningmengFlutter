import 'dart:ui';

class AnimatedPath {
  final Path path;
  final Paint paint;
  final double progress;

  AnimatedPath({
    required this.path,
    required this.paint,
    this.progress = 0.0,
  });

  AnimatedPath copyWith({
    Path? path,
    Paint? paint,
    double? progress,
  }) {
    return AnimatedPath(
      path: path ?? this.path,
      paint: paint ?? this.paint,
      progress: progress ?? this.progress,
    );
  }
}