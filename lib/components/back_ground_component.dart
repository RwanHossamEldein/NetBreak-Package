import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/parallax.dart';
import 'package:flutter/material.dart';
import 'package:net_break/components_config/background_config.dart';

class BackgroundComponent extends ParallaxComponent with HasGameRef {
  final BackgroundConfig backgroundConfig;

  BackgroundComponent({required this.backgroundConfig});

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    parallax = await game.loadParallax(
      [ParallaxImageData(backgroundConfig.imagePath)],
      baseVelocity: Vector2(backgroundConfig.speedX, backgroundConfig.speedY),
      repeat: backgroundConfig.repeat,
      fill: backgroundConfig.fill,
    );
    size = game.size;
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    this.size = size;
  }
}
