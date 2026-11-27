import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:net_break/world_page.dart';

class BatRunGame extends FlameGame with TapDetector, HasCollisionDetection {
  late MyWorld myWorld;
  bool isGameOver = false;

  @override
  Future<void> onLoad() async {
    // overlays.add('PauseButton');
    super.onLoad();
    myWorld = MyWorld(onGameOver: gameOver);
    world = myWorld;

    camera.viewfinder.anchor = Anchor.topLeft;
  }

  @override
  void onTapDown(TapDownInfo info) {
    super.onTapDown(info);

    if (!isGameOver) {
      myWorld.player.jump();
    }
  }

  void gameOver() {
    if (!isGameOver) {
      isGameOver = true;
      pauseEngine();
      overlays.add('GameOver');
    }
  }

  void restart() {
    isGameOver = false;
    overlays.remove('GameOver');
    resumeEngine();
    myWorld = MyWorld(onGameOver: gameOver);
    world = myWorld;
  }

  void pause() {
    if (!isGameOver) {
      pauseEngine();
      overlays.add('Pause');
    }
  }

  void resume() {
    overlays.remove('Pause');
    resumeEngine();
  }
}
