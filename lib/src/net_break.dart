import 'package:flutter/material.dart';
import 'package:net_break/src/config/game_config.dart';
import 'package:net_break/src/net_break_game_widget.dart';
import 'package:net_break/src/network/check_net_connection.dart';

class NetBreak extends StatefulWidget {
  const NetBreak({
    super.key,
    required this.config,
    this.connectionChecker,
    this.onlineBuilder,
    this.gameOverBuilder,
  });

  final GameConfig config;
  final CheckNetConnection? connectionChecker;

  /// What the app displays while the internet is available.
  final WidgetBuilder? onlineBuilder;

  /// Optional custom Game Over UI.
  final GameOverWidgetBuilder? gameOverBuilder;

  @override
  State<NetBreak> createState() => _NetBreakState();
}

class _NetBreakState extends State<NetBreak> {
  late final CheckNetConnection _connectionChecker;
  late final Stream<bool> _connectionStream;
  @override
  void initState() {
    super.initState();
    _connectionChecker = widget.connectionChecker ?? CheckNetConnection();
    _connectionStream = _connectionChecker.onConnectionChanged;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: _connectionStream,
      builder: (context, snapshot) {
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
