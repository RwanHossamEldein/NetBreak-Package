import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/parallax.dart';
import 'package:net_break/components_config/ground_component_config.dart';

class GroundComponent extends ParallaxComponent with HasGameRef {
  GroundComponent({required this.config});

  final GroundConfig config;

  /// The top edge of the ground, used as the floor for other components.
  double get surfaceY => position.y;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    parallax = await game.loadParallax(
      [ParallaxImageData(config.imagePath)],
      baseVelocity: Vector2(config.speedX, 0),
      repeat: config.repeat,
      fill: LayerFill.height,
    );

    _layout(game.size);
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    _layout(size);
  }

  void _layout(Vector2 gameSize) {
    final groundHeight = gameSize.y * config.heightFactor;

    size = Vector2(gameSize.x, groundHeight);
    position = Vector2(0, gameSize.y - groundHeight);
  }
}
