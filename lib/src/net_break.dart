import 'package:flutter/material.dart';
import 'package:net_break/src/config/game_config.dart';
import 'package:net_break/src/net_break_game_widget.dart';
import 'package:net_break/src/network/check_net_connection.dart';

/// Builds the screen shown when connectivity cannot be determined.
typedef ConnectionErrorWidgetBuilder =
    Widget Function(BuildContext context, Object error, StackTrace? stackTrace);

class NetBreak extends StatefulWidget {
  const NetBreak({
    super.key,
    required this.config,
    this.connectionChecker,
    this.onlineBuilder,
    this.gameOverBuilder,
    this.connectionErrorBuilder,
  });

  final GameConfig config;
  final CheckNetConnection? connectionChecker;

  /// What the app displays while the internet is available.
  final WidgetBuilder? onlineBuilder;

  /// Optional custom Game Over UI.
  final GameOverWidgetBuilder? gameOverBuilder;

  /// Customizes the connectivity error state. By default, gameplay is shown.
  final ConnectionErrorWidgetBuilder? connectionErrorBuilder;

  @override
  State<NetBreak> createState() => _NetBreakState();
}

class _NetBreakState extends State<NetBreak> {
  late CheckNetConnection _connectionChecker;
  late Stream<bool> _connectionStream;
  @override
  void initState() {
    super.initState();
    _connectionChecker = widget.connectionChecker ?? CheckNetConnection();
    _connectionStream = _connectionChecker.onConnectionChanged;
  }

  @override
  void didUpdateWidget(covariant NetBreak oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.connectionChecker, widget.connectionChecker)) {
      _connectionChecker = widget.connectionChecker ?? CheckNetConnection();
      _connectionStream = _connectionChecker.onConnectionChanged;
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: _connectionStream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return widget.connectionErrorBuilder?.call(
                context,
                snapshot.error!,
                snapshot.stackTrace,
              ) ??
              NetBreakGameWidget(
                config: widget.config,
                gameOverBuilder: widget.gameOverBuilder,
              );
        }

        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final isConnected = snapshot.data!;

        if (!isConnected) {
          return NetBreakGameWidget(
            config: widget.config,
            gameOverBuilder: widget.gameOverBuilder,
          );
        }

        return widget.onlineBuilder?.call(context) ?? const SizedBox.shrink();
      },
    );
  }
}
