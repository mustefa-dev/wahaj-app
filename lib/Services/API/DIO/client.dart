import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:wahaj/Services/API/DIO/interceptor.dart';
import 'package:wahaj/utils/secrets.dart';

class DioClient  {
  static const String baseURL = '${Secrets.PROD_SERVER_URL}/api/v1/';
  Dio dio = Dio();


  DioClient() {
    dio
      ..options.baseUrl = baseURL
      ..httpClientAdapter
      ..options.headers = {
        'content-Type': 'application/json',
        'accept': 'application/json',
      };
    dio.interceptors.add(DioInterceptor());
    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(
            responseBody: true,
            error: true,
            requestHeader: true,
            responseHeader: true,
            request: true,
            requestBody: true),
      );
    }
  }
}
