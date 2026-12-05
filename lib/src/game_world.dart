import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:net_break/src/components/background_component.dart';
import 'package:net_break/src/components/enemy_component.dart';
import 'package:net_break/src/components/ground_component.dart';
import 'package:net_break/src/components/player_component.dart';
import 'package:net_break/src/config/game_config.dart';

class GameWorld extends World with HasGameReference<FlameGame> {
  GameWorld({required this.config, required this.onGameOver});

  final GameConfig config;
  final void Function() onGameOver;

  late final GroundComponent _ground;
  late final PlayerComponent _player;
  late final Timer _spawnTimer;
  final Random _random = Random();

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    if (config.enemySpawner.enemies.isEmpty) {
      throw ArgumentError.value(
        config.enemySpawner.enemies,
        'config.enemySpawner.enemies',
        'At least one enemy configuration is required.',
      );
    }

    game.camera.viewfinder.anchor = Anchor.topLeft;

    await add(BackgroundComponent(config: config.background));

    _ground = GroundComponent(config: config.ground);
    await add(_ground);

    _player = PlayerComponent(
      config: config.player,
      groundYProvider: () => _ground.surfaceY,
      onCollisionDetected: _handlePlayerCollision,
    );
    await add(_player);

    _spawnTimer = Timer(
      config.enemySpawner.initialDelay,
      repeat: true,
      onTick: _spawnEnemy,
    )..start();
  }

  /// Triggers the player's configured jump action.
  void jump() => _player.jump();

  void _handlePlayerCollision(PositionComponent other) {
    if (other is EnemyComponent) {
      onGameOver();
    }
  }

  void _spawnEnemy() {
    final spawner = config.enemySpawner;
    final enemyConfig =
        spawner.enemies[_random.nextInt(spawner.enemies.length)];

    add(
      EnemyComponent(
        config: enemyConfig,
        groundYProvider: () => _ground.surfaceY,
      ),
    );

    _spawnTimer.limit =
        spawner.minDelay +
        _random.nextDouble() * (spawner.maxDelay - spawner.minDelay);
  }

  @override
  void update(double dt) {
    super.update(dt);
    _spawnTimer.update(dt);
  }
}
