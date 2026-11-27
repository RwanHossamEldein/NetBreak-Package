import 'package:flutter_test/flutter_test.dart';
import 'package:net_break/components_config/player_config.dart';

void main() {
  test('PlayerConfig supports default and overridden values', () {
    const defaultConfig = PlayerConfig(spritePath: 'runner.png');
    const customConfig = PlayerConfig(
      spritePath: 'robot.png',
      jumpVelocity: -650,
    );

    expect(defaultConfig.gravity, 800);
    expect(defaultConfig.jumpVelocity, -500);
    expect(customConfig.spritePath, 'robot.png');
    expect(customConfig.jumpVelocity, -650);
  });
}
