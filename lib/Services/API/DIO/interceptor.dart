import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Models/enum.dart';
import 'package:wahaj/Utils/secrets.dart';
import 'package:wahaj/View/account/loginScreen.dart';
import 'package:wahaj/View/exception.dart';

class DioInterceptor extends Interceptor {
  static bool _isRefreshing = false;
  static final List<Function(String)> _refreshSubscribers = [];

  void _onTokenRefreshed(String newToken) {
    for (var callback in _refreshSubscribers) {
      callback(newToken);
    }
    _refreshSubscribers.clear();
  }

  Future<String?> _getRefreshToken() async {
    final prefs = await StreamingSharedPreferences.instance;
    return prefs.getString('refresh_token', defaultValue: '').getValue();
  }

  Future<void> _saveTokens(Map<String, dynamic> data) async {
    final prefs = await StreamingSharedPreferences.instance;
    final user = data["user"];

    prefs.setString("token", data["accessToken"]);
    prefs.setString("refresh_token", data["refreshToken"]);

    if (user != null) {
      prefs.setString("id", user["id"].toString());
      prefs.setString("name", user["fullName"] ?? '');
      prefs.setString("phone_number", user["phoneNumber"] ?? '');
      prefs.setString("email", user["email"] ?? '');
      prefs.setString("image", user["imageUrl"] ?? '');
    }
  }

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    await StreamingSharedPreferences.instance.then((prefs) {
      String token = prefs.getString('token', defaultValue: '').getValue();
      if (token.isNotEmpty) {
        options.headers.addAll({'Authorization': 'Bearer $token'});
      }
    });

    await InternetConnectionChecker().hasConnection.then((value) {
      if (!value) {
        Get.offAll(() => const ExceptionScreen(status: Exceptions.connectionError));
      }
    });
    return super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.type == DioExceptionType.unknown) {
      return handler.next(err);
    }

    if (err.response != null) {
      if (err.response!.statusCode == 500) {
        Get.offAll(() => const ExceptionScreen(status: Exceptions.internalServerError));
      } else if (err.response!.statusCode == 404) {
        Get.offAll(() => const ExceptionScreen(status: Exceptions.notFound));
      } else if ((err.response!.statusCode == 401 || err.response!.statusCode == 403) &&
          !err.requestOptions.path.contains('login') &&
          !err.requestOptions.path.contains('refresh') &&
          !err.requestOptions.path.contains('register')) {

        // Try to refresh the token
        final refreshed = await _handleTokenRefresh(err.requestOptions);
        if (refreshed != null) {
          // Retry the original request with new token
          return handler.resolve(refreshed);
        }

        // Refresh failed, logout user
        _logoutUser();
      } else if (err.response!.statusCode == 000) {
        Get.offAll(() => const ExceptionScreen(status: Exceptions.maintenance));
      }
    }
    return handler.next(err);
  }

  Future<Response?> _handleTokenRefresh(RequestOptions requestOptions) async {
    final refreshToken = await _getRefreshToken();

    if (refreshToken == null || refreshToken.isEmpty) {
      return null;
    }

    // If already refreshing, wait for it to complete
    if (_isRefreshing) {
      try {
        final newToken = await _waitForRefresh();
        if (newToken != null) {
          return _retryRequest(requestOptions, newToken);
        }
      } catch (e) {
        return null;
      }
      return null;
    }

    _isRefreshing = true;

    try {
      // Create a new Dio instance to avoid interceptor loop
      const baseUrl = '${Secrets.PROD_SERVER_BASE_URL}/api/';
      final dio = Dio(BaseOptions(
        baseUrl: baseUrl,
        headers: {'accept': 'application/json'},
      ));

      final response = await dio.post(
        'auth/refresh',
        data: {'refreshToken': refreshToken},
      );

      if (response.statusCode == 200 && response.data != null) {
        await _saveTokens(response.data);
        final newToken = response.data['accessToken'];

        _onTokenRefreshed(newToken);
        _isRefreshing = false;

        // Retry the original request
        return _retryRequest(requestOptions, newToken);
      }
    } catch (e) {
      _isRefreshing = false;
      _refreshSubscribers.clear();
      return null;
    }

    _isRefreshing = false;
    return null;
  }

  Future<String?> _waitForRefresh() {
    final completer = Future<String?>.delayed(Duration.zero, () {
      return Future.any([
        Future.delayed(const Duration(seconds: 10), () => null),
        Future(() {
          String? token;
          _refreshSubscribers.add((newToken) {
            token = newToken;
          });
          return Future.delayed(const Duration(milliseconds: 100), () => token);
        }),
      ]);
    });
    return completer;
  }

  Future<Response> _retryRequest(RequestOptions requestOptions, String newToken) async {
    const baseUrl = '${Secrets.PROD_SERVER_BASE_URL}/api/';
    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
    ));

    final options = Options(
      method: requestOptions.method,
      headers: {
        ...requestOptions.headers,
        'Authorization': 'Bearer $newToken',
      },
    );

    return dio.request(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: options,
    );
  }

  void _logoutUser() {
    final AuthorizationController authorizationController = Get.find();
    authorizationController.deleteData();
    Get.offAll(() => const LoginScreen());
  }
}
