import 'package:flame/game.dart';

import 'package:flutter/material.dart';
import 'package:net_break/bat_run_game.dart';

void main() {
  runApp(
    GameWidget(
      game: BatRunGame(),

      overlayBuilderMap: {
        'GameOver': (context, BatRunGame game) {
          return Center(
            child: Container(
              color: Colors.black54,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Game Over',
                    style: TextStyle(color: Colors.white, fontSize: 32),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => game.restart(),
                    child: const Text('Restart Game'),
                  ),
                ],
              ),
            ),
          );
        },
      },
    ),
  );
}
