import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network/dio_factory.dart';
import 'package:network/network_config.dart';

void main() {
  test('DioFactory applies immutable network options', () {
    const config = NetworkConfig(
      baseUrl: 'https://example.test/',
      connectTimeout: Duration(seconds: 2),
      receiveTimeout: Duration(seconds: 3),
      sendTimeout: Duration(seconds: 4),
    );

    final dio = DioFactory.create(config);

    expect(dio.options.baseUrl, config.baseUrl);
    expect(dio.options.connectTimeout, config.connectTimeout);
    expect(dio.options.receiveTimeout, config.receiveTimeout);
    expect(dio.options.sendTimeout, config.sendTimeout);
    expect(dio.options.contentType, Headers.formUrlEncodedContentType);
    expect(dio.options.responseType, ResponseType.plain);
    expect(dio.interceptors.whereType<LogInterceptor>(), isEmpty);
  });

  test('debug logging excludes request and response bodies', () {
    final dio = DioFactory.create(const NetworkConfig(enableLogging: true));
    final interceptor = dio.interceptors.whereType<LogInterceptor>().single;

    expect(interceptor.requestBody, isFalse);
    expect(interceptor.responseBody, isFalse);
    expect(interceptor.requestHeader, isFalse);
    expect(interceptor.responseHeader, isFalse);
  });
}
