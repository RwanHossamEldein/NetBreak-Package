import 'package:flame/parallax.dart';
import 'package:flutter/widgets.dart';
import 'package:net_break/src/config/config_validation.dart';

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

  void validate() {
    requireNonEmpty('background.imagePath', imagePath);
    requireFinite('background.speedX', speedX);
    requireFinite('background.speedY', speedY);
  }
}
