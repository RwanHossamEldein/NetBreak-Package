import 'package:flutter/material.dart';
import 'package:net_break/components_config/background_config.dart';
import 'package:net_break/components_config/enemy_config.dart';
import 'package:net_break/components_config/enemy_spawner_config.dart';
import 'package:net_break/components_config/game_config.dart';
import 'package:net_break/components_config/ground_component_config.dart';
import 'package:net_break/components_config/player_config.dart';
import 'package:net_break/net_break_game_widget.dart';

void main() {
  runApp(
    NetBreakGameWidget(
      config: const GameConfig(
        background: BackgroundConfig(imagePath: 'gotham.png'),
        ground: GroundConfig(imagePath: 'ground.png'),
        player: PlayerConfig(spritePath: 'batman_run.png'),
        enemySpawner: EnemySpawnerConfig(
          enemies: [
            EnemyConfig(spritePath: 'barrel.png'),
            EnemyConfig(spritePath: 'joker.png'),
            EnemyConfig(spritePath: 'joker_gas.png'),
          ],
        ),
      ),
    ),
  );
}
