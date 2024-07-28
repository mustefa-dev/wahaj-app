import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Models/enum.dart';
import 'package:wahaj/View/account/loginScreen.dart';
import 'package:wahaj/View/exception.dart';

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
        Get.offAll(() => const ExceptionScreen(status: Exceptions.connectionError,));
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
        Get.offAll(() => const ExceptionScreen(status: Exceptions.internalServerError,));
      } else if (err.response!.statusCode == 404) {
        Get.offAll(() => const ExceptionScreen(status: Exceptions.notFound,));
      } else if ((err.response!.statusCode == 401 ||
          err.response!.statusCode == 403) && !err.requestOptions.path.endsWith('login/student')) {
        final AuthorizationController authorizationController = Get.find();
        authorizationController.deleteData();
        Get.offAll(() => const LoginScreen());
      } else if (err.response!.statusCode == 000) {
        Get.offAll(() => const ExceptionScreen(status: Exceptions.maintenance,));
      }
    }
    return super.onError(err, handler);
  }
}