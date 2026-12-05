import 'package:net_break/src/config/config_validation.dart';
import 'package:net_break/src/config/enemy_config.dart';

/// Defines which enemies can appear and how often they are spawned.
class EnemySpawnerConfig {
  const EnemySpawnerConfig({
    required this.enemies,
    this.initialDelay = 2,
    this.minDelay = 1,
    this.maxDelay = 6,
  }) : assert(initialDelay > 0, 'The initial spawn delay must be positive.'),
       assert(minDelay > 0, 'The minimum spawn delay must be positive.'),
       assert(maxDelay >= minDelay, 'The maximum delay must not be smaller.');

  final List<EnemyConfig> enemies;
  final double initialDelay;
  final double minDelay;
  final double maxDelay;

  void validate() {
    if (enemies.isEmpty) {
      throw ArgumentError.value(
        enemies,
        'enemySpawner.enemies',
        'At least one enemy configuration is required.',
      );
    }
    requirePositive('enemySpawner.initialDelay', initialDelay);
    requirePositive('enemySpawner.minDelay', minDelay);
    requirePositive('enemySpawner.maxDelay', maxDelay);
    if (maxDelay < minDelay) {
      throw ArgumentError.value(
        maxDelay,
        'enemySpawner.maxDelay',
        'Must not be smaller than minDelay.',
      );
    }
    for (var index = 0; index < enemies.length; index++) {
      enemies[index].validate(prefix: 'enemySpawner.enemies[$index]');
    }
  }
}
