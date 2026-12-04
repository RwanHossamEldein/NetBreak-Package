import 'package:flutter_test/flutter_test.dart';
import 'package:net_break/components_config/background_config.dart';
import 'package:net_break/components_config/enemy_config.dart';
import 'package:net_break/components_config/enemy_spawner_config.dart';
import 'package:net_break/components_config/game_config.dart';
import 'package:net_break/components_config/ground_component_config.dart';
import 'package:net_break/components_config/player_config.dart';

void main() {
  test('PlayerConfig supports default and overridden values', () {
    const defaultConfig = PlayerConfig(spritePath: 'runner.png');
    const customConfig = PlayerConfig(
      spritePath: 'robot.png',
      jumpVelocity: -650,
    );

    expect(defaultConfig.gravity, 800);
    expect(defaultConfig.jumpVelocity, -500);
    expect(customConfig.spritePath, 'robot.png');
    expect(customConfig.jumpVelocity, -650);
  });

  test('GameConfig groups all component configurations', () {
    const config = GameConfig(
      background: BackgroundConfig(imagePath: 'background.png'),
      ground: GroundConfig(imagePath: 'ground.png'),
      player: PlayerConfig(spritePath: 'player.png'),
      enemySpawner: EnemySpawnerConfig(
        enemies: [EnemyConfig(spritePath: 'enemy.png')],
      ),
    );

    expect(config.background.imagePath, 'background.png');
    expect(config.enemySpawner.enemies, hasLength(1));
  });
}
