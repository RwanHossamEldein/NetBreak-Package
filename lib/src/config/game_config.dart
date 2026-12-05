import 'package:net_break/src/config/background_config.dart';
import 'package:net_break/src/config/enemy_spawner_config.dart';
import 'package:net_break/src/config/ground_component_config.dart';
import 'package:net_break/src/config/player_config.dart';

/// Defines the components and assets used to build one game instance.
class GameConfig {
  const GameConfig({
    required this.background,
    required this.ground,
    required this.player,
    required this.enemySpawner,
  });

  final BackgroundConfig background;
  final GroundConfig ground;
  final PlayerConfig player;

  /// Defines the enemy variants and their spawn timing.
  final EnemySpawnerConfig enemySpawner;

  void validate() {
    background.validate();
    ground.validate();
    player.validate();
    enemySpawner.validate();
  }
}
