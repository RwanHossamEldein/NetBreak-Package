import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class CheckNetConnection {
  CheckNetConnection({
    InternetConnection? connection,
    Future<bool> Function()? hasInternetAccess,
    Stream<InternetStatus>? statusChanges,
  }) : _connection = connection ?? InternetConnection(),
       _hasInternetAccess = hasInternetAccess,
       _statusChanges = statusChanges;

  final InternetConnection _connection;
  final Future<bool> Function()? _hasInternetAccess;
  final Stream<InternetStatus>? _statusChanges;

  /// Returns whether the device can currently reach the internet.
  Future<bool> checkConnection() =>
      _hasInternetAccess?.call() ?? _connection.hasInternetAccess;

  /// Emits the current connection state, then any later state changes.
  ///
  /// `true` means internet access is available; `false` means it is not.
  /// Repeated identical states are omitted, so a UI only rebuilds when the
  /// effective connection state changes.
  Stream<bool> get onConnectionChanged async* {
    var previousState = await checkConnection();
    yield previousState;

    await for (final status in _statusChanges ?? _connection.onStatusChange) {
      final isConnected = status == InternetStatus.connected;
      if (isConnected == previousState) continue;

      previousState = isConnected;
      yield isConnected;
    }
  }
}
