import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';
import 'package:wahaj/View/account/loginScreen.dart';

class DioInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      String token = prefs.getString('token', defaultValue: '').getValue();
      if(token.isNotEmpty) {
        options.headers.addAll({'Authorization': 'Bearer $token'});
      }
    });

    await InternetConnectionChecker().hasConnection.then((value) {
      if (!value) {
        // TODO: FORWARD TO No Internet Connection Page
      }
    });
    return super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.type == DioExceptionType.unknown) {
      return;
    }
    if(err.response != null) {
      if (err.response!.statusCode == 500) {
        // TODO: FORWARD TO 500 PAGE (Updating Page)
      } else if (err.response!.statusCode == 404) {
        // TODO: FORWARD TO 404 PAGE (No Data Found Page)
      } else if ((err.response!.statusCode == 401 ||
          err.response!.statusCode == 403) && !err.requestOptions.path.endsWith('auth/login')) {
        Get.offAll(() => const LoginScreen());
        // login
      } else if (err.response!.statusCode == 000) {
        // TODO: FORWARD TO 000 PAGE (Maintenances Page)
      }
    }
    return super.onError(err, handler);
  }
}