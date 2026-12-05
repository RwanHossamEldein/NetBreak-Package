import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:net_break/components_config/player_config.dart';

class PlayerComponent extends SpriteAnimationComponent
    with CollisionCallbacks, HasGameReference<FlameGame> {
  PlayerComponent({
    required this.config,
    this.onCollisionDetected,
    required this.groundYProvider,
  }) : super(size: Vector2(config.width, config.height), anchor: Anchor.center);

  final PlayerConfig config;

  /// Supplies the current floor position without coupling the player to GroundComponent.
  final double Function() groundYProvider;

  double get _groundY => groundYProvider();

  double get _floorY =>
      _groundY - size.y / 2 + config.groundOffsetY;

  /// Lets the host game decide how to handle a collision.
  final void Function(PositionComponent other)? onCollisionDetected;

  double _velocityY = 0;
  bool _isOnGround = false;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    add(
      RectangleHitbox(
        size: Vector2(config.hitboxWidth, config.hitboxHeight),
        position: Vector2(config.hitboxX, config.hitboxY),
      ),
    );

    final spriteSheet = await game.images.load(config.spritePath);

    animation = SpriteAnimation.fromFrameData(
      spriteSheet,
      SpriteAnimationData.sequenced(
        amount: config.frameCount,
        stepTime: config.frameDuration,
        textureSize: Vector2(config.frameWidth, config.frameHeight),
      ),
    );

    reset();
  }

  void jump() {
    if (!_isOnGround) return;
    _velocityY = config.jumpVelocity;
    _isOnGround = false;
  }

  void reset() {
    _velocityY = 0;
    position = Vector2(config.startX, _floorY);
    _isOnGround = true;
  }

  @override
  void update(double dt) {
    super.update(dt);

    _velocityY += config.gravity * dt;
    position.y += _velocityY * dt;

    if (position.y >= _floorY) {
      position.y = _floorY;
      _velocityY = 0;
      _isOnGround = true;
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
