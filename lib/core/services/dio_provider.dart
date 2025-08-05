import 'package:dio/dio.dart';

class DioProvider {
  static Dio createDio() {
    final options = BaseOptions(
      baseUrl: "https://swastik.online/Mobile/", // global baseUrl
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      contentType: "application/json",
    );

    final dio = Dio(options);

    // Optional: Add interceptors
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
    return dio;
  }
}
