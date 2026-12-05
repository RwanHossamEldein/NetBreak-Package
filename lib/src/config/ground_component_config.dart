import 'package:flutter/widgets.dart';
import 'package:net_break/src/config/config_validation.dart';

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

  void validate() {
    requireNonEmpty('ground.imagePath', imagePath);
    requireFinite('ground.speedX', speedX);
    requirePositive('ground.heightFactor', heightFactor);
    if (heightFactor > 1) {
      throw ArgumentError.value(
        heightFactor,
        'ground.heightFactor',
        'Must not be greater than one.',
      );
    }
  }
}
