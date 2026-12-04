import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/parallax.dart';
import 'package:net_break/components_config/background_config.dart';

class BackgroundComponent extends ParallaxComponent {
  BackgroundComponent({required this.config});

  final BackgroundConfig config;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    parallax = await game.loadParallax(
      [ParallaxImageData(config.imagePath)],
      baseVelocity: Vector2(config.speedX, config.speedY),
      repeat: config.repeat,
      fill: config.fill,
    );
    size = game.size;
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    this.size = size;
  }
}
