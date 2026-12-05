import 'package:flame/parallax.dart';
import 'package:flutter/widgets.dart';

class BackgroundConfig {
  const BackgroundConfig({
    required this.imagePath,
    this.speedX = 20,
    this.speedY = 0,
    this.repeat = ImageRepeat.repeatX,
    this.fill = LayerFill.height,
  });

  final String imagePath;
  final double speedX;
  final double speedY;
  final ImageRepeat repeat;
  final LayerFill fill;
}
