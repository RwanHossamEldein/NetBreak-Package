class EnemyConfig {
  const EnemyConfig({
    required this.spritePath,
    this.width = 90,
    this.height = 90,
    this.speed = 200,

    this.spawnPadding = 0,
  });

  final String spritePath;
  final double width;
  final double height;
  final double speed;

  final double spawnPadding;
}
