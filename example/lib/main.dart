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
  bool _useCustomGameOver = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NetBreak example',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: Scaffold(
        appBar: AppBar(title: const Text('NetBreak example')),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: false, label: Text('Default Game Over')),
                  ButtonSegment(value: true, label: Text('Custom Game Over')),
                ],
                selected: {_useCustomGameOver},
                onSelectionChanged: (selection) {
                  setState(() {
                    _useCustomGameOver = selection.first;
                  });
                },
              ),
            ),
            Expanded(
              child: NetBreak(
                config: const GameConfig(
                  background: BackgroundConfig(imagePath: 'gotham.png'),
                  ground: GroundConfig(imagePath: 'ground.png'),
                  player: PlayerConfig(
                    spritePath: 'batman_run.png',
                    groundOffsetY: 25,
                  ),
                  enemySpawner: EnemySpawnerConfig(
                    enemies: [
                      EnemyConfig(spritePath: 'barrel.png'),
                      EnemyConfig(spritePath: 'joker.png'),
                      EnemyConfig(spritePath: 'joker_gas.png'),
                    ],
                  ),
                ),
                onlineBuilder: (context) => const Center(
                  child: Text(
                    'Internet connected.\nTurn off the connection to play.',
                    textAlign: TextAlign.center,
                  ),
                ),
                gameOverBuilder: _useCustomGameOver
                    ? _customGameOverBuilder
                    : null,
              ),
            ),
          ],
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
