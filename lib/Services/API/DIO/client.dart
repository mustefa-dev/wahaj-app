import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:wahaj/Services/API/DIO/interceptor.dart';
import 'package:wahaj/utils/secrets.dart';

class DioClient  {
  static const String baseURL = '${Secrets.SERVER_BASE_URL}/api/';
  Dio dio = Dio();


  DioClient() {
    dio
      ..options.baseUrl = baseURL
      ..options.connectTimeout = const Duration(minutes: 10)
      ..options.receiveTimeout = const Duration(minutes: 10)
      ..httpClientAdapter
      ..options.headers = {
        'content-Type': 'application/json',
        'accept': 'application/json',
        'Accept-Ranges': 'bytes'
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
