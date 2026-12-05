class PlayerConfig {
  const PlayerConfig({
    required this.spritePath,
    this.width = 200,
    this.height = 200,
    this.frameCount = 6,
    this.frameDuration = 0.2,
    this.frameWidth = 210,
    this.frameHeight = 210,
    this.gravity = 800,
    this.jumpVelocity = -500,
    this.startX = 150,
    this.groundOffsetY = 25,

    this.hitboxWidth = 60,
    this.hitboxHeight = 150,
    this.hitboxX = 70,
    this.hitboxY = 30,
  });

  final String spritePath;
  final double width, height;
  final int frameCount;
  final double frameDuration;
  final double frameWidth, frameHeight;
  final double gravity;
  final double jumpVelocity;
  final double startX;

  /// Moves the player's visual sprite down to compensate for transparent pixels.
  final double groundOffsetY;

  final double hitboxWidth, hitboxHeight, hitboxX, hitboxY;
}
