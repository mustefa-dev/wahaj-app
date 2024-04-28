import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;

Future<bool> checkInternetConnection() async {
  try {
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      return false;
    } else {
      return await _checkInternetAccess();
    }
  } catch (e) {
    return false;
  }
}

Future<bool> _checkInternetAccess() async {
  try {
    final result = await http.get(Uri.parse("http://www.google.com"),
        headers: {'Content-Type': 'application/json'}).timeout(
      const Duration(seconds: 5),
    );
    return result.statusCode == 200;
  } on Exception {
    return false;
  }
}
