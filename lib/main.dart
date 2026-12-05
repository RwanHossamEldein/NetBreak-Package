import 'package:flutter/material.dart';
import 'package:net_break/net_break.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OfflineGameGate(
        config: const GameConfig(
          background: BackgroundConfig(imagePath: 'gotham.png'),
          ground: GroundConfig(imagePath: 'ground.png'),
          player: PlayerConfig(spritePath: 'batman_run.png', groundOffsetY: 25),
          enemySpawner: EnemySpawnerConfig(
            enemies: [
              EnemyConfig(spritePath: 'barrel.png'),
              EnemyConfig(spritePath: 'joker.png'),
              EnemyConfig(spritePath: 'joker_gas.png'),
            ],
          ),
        ),
        onlineBuilder: (context) => const Center(
          child: Scaffold(
            body: Text(
              'You are online!',
              style: TextStyle(color: Colors.green, fontSize: 32),
            ),
          ),
        ),
      ),
    ),
  );
}
