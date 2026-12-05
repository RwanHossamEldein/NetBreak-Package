import 'package:net_break/src/config/config_validation.dart';

class EnemyConfig {
  const EnemyConfig({
    required this.spritePath,
    this.width = 90,
    this.height = 90,
    this.speed = 200,
    this.spawnPadding = 0,
    this.heightAboveGround = 0,
  });

  final String spritePath;
  final double width;
  final double height;
  final double speed;
  final double spawnPadding;

  /// Distance between the enemy's bottom edge and the ground.
  final double heightAboveGround;

  void validate({String prefix = 'enemy'}) {
    requireNonEmpty('$prefix.spritePath', spritePath);
    requirePositive('$prefix.width', width);
    requirePositive('$prefix.height', height);
    requirePositive('$prefix.speed', speed);
    requireNonNegative('$prefix.spawnPadding', spawnPadding);
    requireNonNegative('$prefix.heightAboveGround', heightAboveGround);
  }
}
