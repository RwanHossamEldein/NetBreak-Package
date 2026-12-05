import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:net_break/src/config/enemy_config.dart';

class EnemyComponent extends SpriteComponent
    with CollisionCallbacks, HasGameReference<FlameGame> {
  EnemyComponent({
    required this.config,
    this.onCollisionDetected,
    this.onExitScreen,
    required this.groundYProvider,
  }) : super(size: Vector2(config.width, config.height), anchor: Anchor.center);

  final EnemyConfig config;

  /// Supplies the current floor position without coupling the enemy to GroundComponent.
  final double Function() groundYProvider;

  double get _groundY => groundYProvider();

  /// Lets the host game decide how to handle a collision.
  final void Function(PositionComponent other)? onCollisionDetected;

  /// Called when the enemy leaves the screen.
  final void Function()? onExitScreen;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    sprite = await game.loadSprite(config.spritePath);
    add(RectangleHitbox());

    position = Vector2(
      game.size.x + size.x + config.spawnPadding,
      _groundY - size.y / 2 - config.heightAboveGround,
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    position.y = _groundY - size.y / 2 - config.heightAboveGround;
    position.x -= config.speed * dt;

    if (position.x < -size.x) {
      onExitScreen?.call();
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);
    onCollisionDetected?.call(other);
  }
}
