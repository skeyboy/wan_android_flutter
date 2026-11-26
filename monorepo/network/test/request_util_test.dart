import 'dart:convert';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network/bean/app_response.dart';
import 'package:network/bean/banner_entity.dart';
import 'package:network/request_util.dart';

class _FakeAdapter implements HttpClientAdapter {
  final Future<ResponseBody> Function(RequestOptions options) handler;

  _FakeAdapter(this.handler);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) {
    return handler(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _json(Object? value, {int statusCode = 200}) {
  return ResponseBody.fromString(
    jsonEncode(value),
    statusCode,
    headers: <String, List<String>>{
      Headers.contentTypeHeader: <String>['application/json'],
    },
  );
}

HttpGo _httpGo(_FakeAdapter adapter) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://example.test',
      responseType: ResponseType.plain,
    ),
  )..httpClientAdapter = adapter;
  return HttpGo(dio: dio);
}

void main() {
  test('initialize is idempotent with an injected cookie manager', () async {
    final jar = DefaultCookieJar();
    final dio = Dio()..interceptors.add(CookieManager(jar));
    final httpGo = HttpGo(dio: dio);

    await Future.wait(<Future<void>>[httpGo.initialize(), httpGo.initialize()]);
    await httpGo.clearCookies();

    expect(httpGo.cookieJar, same(jar));
    expect(dio.interceptors.whereType<CookieManager>(), hasLength(1));
  });

  test('HttpGo decodes a typed response through a fake adapter', () async {
    final httpGo = _httpGo(
      _FakeAdapter(
        (_) async => _json(<String, dynamic>{
          'errorCode': 0,
          'data': <String, dynamic>{'id': '3', 'title': 'Banner'},
        }),
      ),
    );

    final response = await httpGo.get<BannerEntity>(
      '/banner/json',
      decoder: (json) =>
          BannerEntity.fromJson(Map<String, dynamic>.from(json as Map)),
    );

    expect(response.isSuccessful, isTrue);
    expect(response.data!.id, 3);
    expect(response.data!.title, 'Banner');
  });

  test('HttpGo converges malformed JSON into a parse failure', () async {
    final httpGo = _httpGo(
      _FakeAdapter((_) async => ResponseBody.fromString('{broken', 200)),
    );

    final response = await httpGo.get<dynamic>('/broken');

    expect(response.isSuccessful, isFalse);
    expect(response.failure, AppResponseFailure.parse);
    expect(response.errorMsg, contains('Invalid JSON response'));
  });

  test('HttpGo converges decoder type errors into a parse failure', () async {
    final httpGo = _httpGo(
      _FakeAdapter(
        (_) async =>
            _json(<String, dynamic>{'errorCode': 0, 'data': <dynamic>[]}),
      ),
    );

    final response = await httpGo.get<BannerEntity>(
      '/banner/json',
      decoder: (json) => BannerEntity.fromJson(json as Map<String, dynamic>),
    );

    expect(response.isSuccessful, isFalse);
    expect(response.failure, AppResponseFailure.parse);
    expect(response.errorMsg, contains('Failed to decode'));
  });

  test('HttpGo converges DioException into a dio failure', () async {
    final httpGo = _httpGo(
      _FakeAdapter(
        (options) async => throw DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          message: 'offline',
        ),
      ),
    );

    final response = await httpGo.get<dynamic>('/offline');

    expect(response.isSuccessful, isFalse);
    expect(response.failure, AppResponseFailure.dio);
    expect(response.errorMsg, 'Network connection failed');
  });

  test('HttpGo distinguishes timeout and cancellation failures', () async {
    final timeoutHttpGo = _httpGo(
      _FakeAdapter(
        (options) async => throw DioException(
          requestOptions: options,
          type: DioExceptionType.receiveTimeout,
        ),
      ),
    );
    final onlineHttpGo = _httpGo(
      _FakeAdapter(
        (_) async => _json(<String, dynamic>{'errorCode': 0, 'data': null}),
      ),
    );
    final cancelToken = CancelToken()..cancel('cancelled');

    final timeout = await timeoutHttpGo.get<dynamic>('/slow');
    final cancelled = await onlineHttpGo.get<dynamic>(
      '/cancelled',
      cancelToken: cancelToken,
    );

    expect(timeout.failure, AppResponseFailure.timeout);
    expect(cancelled.failure, AppResponseFailure.cancelled);
  });

  test(
    'invalid token in a successful HTTP envelope invokes the callback',
    () async {
      var expirations = 0;
      final httpGo = _httpGo(
        _FakeAdapter(
          (_) async => _json(<String, dynamic>{
            'errorCode': -1001,
            'errorMsg': 'expired',
            'data': null,
          }),
        ),
      )..onSessionExpired = () => expirations++;

      final response = await httpGo.get<dynamic>('/expired');

      expect(response.errorCode, -1001);
      expect(expirations, 1);
    },
  );

  test(
    'HTTP 401 invokes the session callback and returns a dio failure',
    () async {
      var expirations = 0;
      final httpGo = _httpGo(
        _FakeAdapter(
          (_) async => _json(<String, dynamic>{
            'message': 'unauthorized',
          }, statusCode: 401),
        ),
      )..onSessionExpired = () => expirations++;

      final response = await httpGo.get<dynamic>('/private');

      expect(response.failure, AppResponseFailure.dio);
      expect(response.errorMsg, contains('401'));
      expect(expirations, 1);
    },
  );
}
