import 'package:flutter/material.dart';
import 'package:net_break/net_break.dart';

void main() {
  runApp(const NetBreakExampleApp());
}

class NetBreakExampleApp extends StatefulWidget {
  const NetBreakExampleApp({super.key});

  @override
  State<NetBreakExampleApp> createState() => _NetBreakExampleAppState();
}

class _NetBreakExampleAppState extends State<NetBreakExampleApp> {
  final bool _useCustomGameOver = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NetBreak example',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: Scaffold(
        body: NetBreak(
          config: const GameConfig(
            background: BackgroundConfig(
              imagePath: 'blockbound_background.png',
            ),
            ground: GroundConfig(imagePath: 'blockbound_ground.png'),
            player: PlayerConfig(
              spritePath: 'blockbound_player_run.png',
              jumpVelocity: -700,

              groundOffsetY: 40,
            ),
            enemySpawner: EnemySpawnerConfig(
              enemies: [
                EnemyConfig(spritePath: 'blockbound_firefly.png'),
                EnemyConfig(spritePath: 'blockbound_golem.png'),
                EnemyConfig(spritePath: 'blockbound_slime.png'),
              ],
            ),
          ),
          onlineBuilder: (context) => const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.wifi, size: 100, color: Colors.green),
                SizedBox(height: 16),
                Text(
                  'Internet connected.\nTurn off the connection to play.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 32, color: Colors.green),
                ),
              ],
            ),
          ),
          gameOverBuilder: _useCustomGameOver ? _customGameOverBuilder : null,
        ),
      ),
    );
  }
}

Widget _customGameOverBuilder(BuildContext context, NetBreakGame game) {
  return Center(
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Custom Game Over',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: game.restart,
              child: const Text('Play again'),
            ),
          ],
        ),
      ),
    ),
  );
}
