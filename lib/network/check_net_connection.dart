import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class CheckNetConnection {
  Future<bool> checkConnection() async {
    final bool isConnected = await InternetConnection().hasInternetAccess;
    return isConnected;
  }
}
