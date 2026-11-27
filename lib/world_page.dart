import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:net_break/components/back_ground_component.dart';
import 'package:net_break/components/enemy_component.dart';
import 'package:net_break/components/ground_component.dart';
import 'package:net_break/components/player_component.dart';
import 'package:net_break/components_config/background_config.dart';
import 'package:net_break/components_config/enemy_component_config.dart';
import 'package:net_break/components_config/ground_component_config.dart';
import 'package:net_break/components_config/player_config.dart';

class MyWorld extends World with HasGameReference<FlameGame> {
  MyWorld({required this.onGameOver});

  /// The host game owns the game-over behavior and UI.
  final void Function() onGameOver;

  late final GroundComponent ground;
  late final PlayerComponent player;
  late Timer timer;
  final Random random = Random();

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    game.camera.viewfinder.anchor = Anchor.topLeft;

    await add(
      BackgroundComponent(
        backgroundConfig: const BackgroundConfig(imagePath: 'gotham.png'),
      ),
    );

    ground = GroundComponent(
      config: const GroundConfig(imagePath: 'ground.png'),
    );
    await add(ground);

    player = PlayerComponent(
      config: const PlayerConfig(spritePath: 'batman_run.png'),
      groundYProvider: () => ground.surfaceY,
      onCollisionDetected: _handlePlayerCollision,
    );
    await add(player);

    timer = Timer(2, repeat: true, onTick: spawnEnemy)..start();
  }

  void _handlePlayerCollision(PositionComponent other) {
    if (other is EnemyComponent) {
      onGameOver();
    }
  }

  void spawnEnemy() {
    final enemyImages = ['barrel.png', 'joker.png', 'joker_gas.png'];

    final randomImage = enemyImages[random.nextInt(enemyImages.length)];

    add(
      EnemyComponent(
        config: EnemyConfig(spritePath: randomImage),
        groundYProvider: () => ground.surfaceY,
      ),
    );

    timer.limit = 1.0 + random.nextDouble() * 5.0;
  }

  @override
  void update(double dt) {
    super.update(dt);

    timer.update(dt);
  }
}
