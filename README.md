# NetBreak

NetBreak is a configurable Flutter/Flame endless-runner that can be displayed
when an app loses internet connectivity. The package owns the connectivity
switch and the game shell; the host app owns the online screen and the visual
configuration.

## Features

- Shows an `onlineBuilder` while the connection is available.
- Starts the Flame game automatically when the connection is offline.
- Keeps all game assets and gameplay values in a single `GameConfig`.
- Supports multiple enemy variants and configurable spawn timing.
- Provides a default Game Over overlay or a custom `gameOverBuilder`.
- Lets the host app decide how connectivity-check errors are presented.
- Exposes a small public API from `package:net_break/net_break.dart`.

## Demo

See NetBreak in action:



<img width="800" height="356" alt="untitled211-ezgif com-optimize" src="https://github.com/user-attachments/assets/0b8aae15-a7d4-4cb3-86ce-a078427a885f" />




## Installation

This repository is currently configured as a local package (`publish_to: none`).
Add it to an application with a path dependency while developing:

```yaml
dependencies:
  net_break:
    path: ../net_break
```

Then run:

```shell
flutter pub get
```

## Minimal usage

Import the public barrel file and provide a `GameConfig`:

```dart
import 'package:flutter/material.dart';
import 'package:net_break/net_break.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: NetBreak(
        config: const GameConfig(
          background: BackgroundConfig(imagePath: 'assets/images/background.png'),
          ground: GroundConfig(imagePath: 'assets/images/ground.png'),
          player: PlayerConfig(
            spritePath: 'assets/images/player_run.png',
          ),
          enemySpawner: EnemySpawnerConfig(
            enemies: [
              EnemyConfig(spritePath: 'assets/images/enemy.png'),
            ],
          ),
        ),
        onlineBuilder: (_) => const Center(
          child: Text('You are online'),
        ),
      ),
    );
  }
}
```

Treat `GameConfig` as immutable after construction. Configure one game instance
when constructing `NetBreak`; changing configuration values later does not
rebuild an existing Flame game. Asset paths are resolved by Flutter, so each
application must list its images in its own `pubspec.yaml`.

## Configuration

- `BackgroundConfig`: background image, scroll speeds, repeat mode, and layer
  fill behavior.
- `GroundConfig`: ground image, horizontal speed, repeat mode, and the fraction
  of the game height occupied by the ground.
- `PlayerConfig`: sprite sheet path, size, animation frames, gravity, jump
  velocity, starting position, sprite offset, and hitbox values.
- `EnemyConfig`: one enemy sprite, size, movement speed, and spawn padding.
- `EnemySpawnerConfig`: the available enemy variants and initial/minimum/
  maximum spawn delays.

All configuration is validated at game startup. Empty asset paths or
non-positive dimensions/timings fail early with an `ArgumentError` instead of
producing a partially initialized game. Flutter still reports missing assets at
runtime, so make sure every configured asset is declared by the host app.

## Connectivity and overlays

When the connection is available, `onlineBuilder` is rendered. When it is
offline, NetBreak renders `NetBreakGameWidget` and the game can be played
without a network. If the connectivity check itself fails, the default behavior
also falls back to the game so a transient checker error does not block play.

To render a dedicated error state, provide `connectionErrorBuilder`:

```dart
NetBreak(
  config: config,
  connectionErrorBuilder: (context, error, stackTrace) {
    return Center(child: Text('Connection check failed: $error'));
  },
)
```

The default Game Over UI contains a restart button. Replace it per game:

```dart
NetBreak(
  config: config,
  gameOverBuilder: (context, game) {
    return Center(
      child: FilledButton(
        onPressed: game.restart,
        child: const Text('Play again'),
      ),
    );
  },
)
```

## Example application

The `example/` directory demonstrates the package with local assets, an online
screen, offline gameplay, and both default and custom Game Over overlays:

```shell
cd example
flutter pub get
flutter run
```

To test the offline path, run the example and disable the device's internet
connection. The host application must also declare the platform permissions it
needs. The example includes Android `INTERNET` permission and the macOS network
client entitlement as a reference.

## Development

From the package root:

```shell
flutter analyze
flutter test
```

## Assets and licensing

The package source code is released under the MIT License (see `LICENSE`).
Example images are demonstration assets and may have separate copyright or
trademark restrictions. Replace them with assets that your application is
licensed to distribute before shipping a product.
