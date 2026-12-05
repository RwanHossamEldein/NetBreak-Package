import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:net_break/components_config/game_config.dart';
import 'package:net_break/game_world.dart';

/// The game engine for a configurable endless runner.
class NetBreakGame extends FlameGame with TapCallbacks, HasCollisionDetection {
  NetBreakGame({required this.config});

  final GameConfig config;
  late GameWorld _world;
  bool isGameOver = false;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    _world = GameWorld(config: config, onGameOver: gameOver);
    world = _world;
    camera.viewfinder.anchor = Anchor.topLeft;
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);

    if (isLoaded && !isGameOver && _world.isLoaded && _world.isMounted) {
      _world.jump();
    }
  }

  void gameOver() {
    if (isGameOver) return;

    isGameOver = true;
    pauseEngine();
    overlays.add('GameOver');
  }

  void restart() {
    isGameOver = false;
    overlays.remove('GameOver');
    resumeEngine();
    _world = GameWorld(config: config, onGameOver: gameOver);
    world = _world;
  }
}
