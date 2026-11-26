import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'network_config.dart';

/// Creates independently configured Dio instances.
class DioFactory {
  const DioFactory._();

  static Dio create(NetworkConfig config) {
    final dio = Dio(
      BaseOptions(
        baseUrl: config.baseUrl,
        connectTimeout: config.connectTimeout,
        receiveTimeout: config.receiveTimeout,
        sendTimeout: config.sendTimeout,
        contentType: Headers.formUrlEncodedContentType,
        responseType: ResponseType.plain,
      ),
    );
    if (kDebugMode && config.enableLogging) {
      dio.interceptors.add(
        LogInterceptor(
          requestBody: false,
          responseBody: false,
          requestHeader: false,
          responseHeader: false,
        ),
      );
    }
    return dio;
  }
}
