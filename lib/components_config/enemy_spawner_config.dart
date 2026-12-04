import 'package:net_break/components_config/enemy_config.dart';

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
}
