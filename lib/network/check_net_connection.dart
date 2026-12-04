import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class CheckNetConnection {
  CheckNetConnection({InternetConnection? connection})
    : _connection = connection ?? InternetConnection();

  final InternetConnection _connection;

  /// Returns whether the device can currently reach the internet.
  Future<bool> checkConnection() => _connection.hasInternetAccess;

  /// Emits the current connection state, then any later state changes.
  ///
  /// `true` means internet access is available; `false` means it is not.
  /// Repeated identical states are omitted, so a UI only rebuilds when the
  /// effective connection state changes.
  Stream<bool> get onConnectionChanged async* {
    var previousState = await checkConnection();
    yield previousState;

    await for (final status in _connection.onStatusChange) {
      final isConnected = status == InternetStatus.connected;
      if (isConnected == previousState) continue;

      previousState = isConnected;
      yield isConnected;
    }
  }
}
