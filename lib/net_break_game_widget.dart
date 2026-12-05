import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:net_break/components_config/game_config.dart';
import 'package:net_break/net_break_game.dart';

/// Builds the overlay shown when the player loses the game.
typedef GameOverWidgetBuilder =
    Widget Function(BuildContext context, NetBreakGame game);

/// Hosts [NetBreakGame] and provides a customizable game-over overlay.
class NetBreakGameWidget extends StatefulWidget {
  const NetBreakGameWidget({
    super.key,
    required this.config,
    this.gameOverBuilder,
  });

  /// Initial settings for each game session.
  ///
  /// Passing a different config instance starts a new game. Reusing the same
  /// instance preserves the current session. Keep this value stable across
  /// rebuilds and create a new config when intentionally changing settings.
  /// Do not mutate nested collections such as the enemy list in place.
  final GameConfig config;

  /// Replaces the default game-over overlay when provided.
  final GameOverWidgetBuilder? gameOverBuilder;

  @override
  State<NetBreakGameWidget> createState() => _NetBreakGameWidgetState();
}

class _NetBreakGameWidgetState extends State<NetBreakGameWidget> {
  late NetBreakGame _game;

  @override
  void initState() {
    super.initState();
    _game = NetBreakGame(config: widget.config);
  }

  @override
  void didUpdateWidget(covariant NetBreakGameWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.config, widget.config)) {
      _game = NetBreakGame(config: widget.config);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GameWidget<NetBreakGame>(
      // Remount on replacement so Flame disposes the previous game session.
      key: ObjectKey(_game),
      game: _game,
      overlayBuilderMap: {
        'GameOver': (context, game) {
          return Material(
            type: MaterialType.transparency,
            child: (widget.gameOverBuilder ?? defaultGameOverBuilder)(
              context,
              game,
            ),
          );
        },
      },
    );
  }
}

/// The overlay used when no custom [GameOverWidgetBuilder] is supplied.
Widget defaultGameOverBuilder(BuildContext context, NetBreakGame game) {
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
            onPressed: game.restart,
            child: const Text('Restart Game'),
          ),
        ],
      ),
    ),
  );
}
