import 'package:flutter/widgets.dart';

class GroundConfig {
  const GroundConfig({
    required this.imagePath,
    this.speedX = 200,
    this.heightFactor = 0.15,
    this.repeat = ImageRepeat.repeatX,
  });

  final String imagePath;
  final double speedX;

  /// The fraction of the game height occupied by the ground.
  final double heightFactor;
  final ImageRepeat repeat;
}
