import 'dart:convert';

import 'package:base/constants/constants.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:path_provider/path_provider.dart';

import 'bean/app_response.dart';

/// Injectable HTTP boundary for WanAndroid.
///
/// All transport, cancellation, timeout and decoding failures are represented
/// by [AppResponse]; callers do not need to catch Dio exceptions.
class HttpGo {
  final Dio _dio;

  /// Called when the server reports an invalid token (or HTTP 401/403).
  void Function()? onSessionExpired;

  CookieJar? cookieJar;
  Future<void>? _initialization;

  HttpGo({required Dio dio}) : _dio = dio;

  /// Adds persistent cookie storage once. Concurrent calls share one load.
  Future<void> initialize() {
    final current = _initialization;
    if (current != null) return current;

    final initialization = _initializeCookies();
    _initialization = initialization;
    return initialization.catchError((Object error, StackTrace stackTrace) {
      if (identical(_initialization, initialization)) {
        _initialization = null;
      }
      Error.throwWithStackTrace(error, stackTrace);
    });
  }

  Future<void> _initializeCookies() async {
    final existing = _dio.interceptors.whereType<CookieManager>();
    if (existing.isNotEmpty) {
      cookieJar = existing.first.cookieJar;
      return;
    }

    final directory = await getApplicationDocumentsDirectory();
    final jar = PersistCookieJar(
      storage: FileStorage('${directory.path}/.cookies/'),
    );
    cookieJar = jar;
    _dio.interceptors.add(CookieManager(jar));
  }

  /// Clears both in-memory and persisted cookies.
  Future<void> clearCookies() async {
    await initialize();
    await cookieJar?.deleteAll();
  }

  Future<AppResponse<T>> request<T>(
    String url,
    String method, {
    Object? data,
    Map<String, dynamic>? queryParams,
    CancelToken? cancelToken,
    Options? options,
    ProgressCallback? progressCallback,
    ProgressCallback? receiveCallback,
    AppResponseDecoder<T>? decoder,
  }) async {
    try {
      final response = await _dio.request<dynamic>(
        url,
        data: data,
        queryParameters: queryParams,
        cancelToken: cancelToken,
        options: (options ?? Options())..method = method,
        onSendProgress: progressCallback,
        onReceiveProgress: receiveCallback,
      );
      final json = _decodeEnvelope(response.data);
      final envelope = AppResponse<dynamic>.fromJson(json);
      if (envelope.errorCode == Constant.invalidateToken) {
        onSessionExpired?.call();
      }
      return AppResponse<T>.fromJson(json, decoder: decoder);
    } on DioException catch (error) {
      if (error.response?.statusCode == 401 ||
          error.response?.statusCode == 403) {
        onSessionExpired?.call();
      }
      return _dioFailure<T>(error);
    } on FormatException catch (error) {
      return _failure<T>(
        'Invalid JSON response: ${error.message}',
        AppResponseFailure.parse,
      );
    } on TypeError catch (error) {
      return _failure<T>(
        'Invalid response type: $error',
        AppResponseFailure.parse,
      );
    } on Object catch (error) {
      return _failure<T>('Request failed: $error', AppResponseFailure.unknown);
    }
  }

  Future<AppResponse<T>> get<T>(
    String url, {
    Object? data,
    Map<String, dynamic>? queryParams,
    CancelToken? cancelToken,
    Options? options,
    ProgressCallback? progressCallback,
    ProgressCallback? receiveCallback,
    AppResponseDecoder<T>? decoder,
  }) {
    return request<T>(
      url,
      'GET',
      data: data,
      queryParams: queryParams,
      cancelToken: cancelToken,
      options: options,
      progressCallback: progressCallback,
      receiveCallback: receiveCallback,
      decoder: decoder,
    );
  }

  Future<AppResponse<T>> post<T>(
    String url, {
    Object? data,
    Map<String, dynamic>? queryParams,
    CancelToken? cancelToken,
    Options? options,
    ProgressCallback? progressCallback,
    ProgressCallback? receiveCallback,
    AppResponseDecoder<T>? decoder,
  }) {
    return request<T>(
      url,
      'POST',
      data: data,
      queryParams: queryParams,
      cancelToken: cancelToken,
      options: options,
      progressCallback: progressCallback,
      receiveCallback: receiveCallback,
      decoder: decoder,
    );
  }

  Future<AppResponse<T>> put<T>(
    String url, {
    Object? data,
    Map<String, dynamic>? queryParams,
    CancelToken? cancelToken,
    Options? options,
    ProgressCallback? progressCallback,
    ProgressCallback? receiveCallback,
    AppResponseDecoder<T>? decoder,
  }) {
    return request<T>(
      url,
      'PUT',
      data: data,
      queryParams: queryParams,
      cancelToken: cancelToken,
      options: options,
      progressCallback: progressCallback,
      receiveCallback: receiveCallback,
      decoder: decoder,
    );
  }

  Future<AppResponse<T>> delete<T>(
    String url, {
    Object? data,
    Map<String, dynamic>? queryParams,
    CancelToken? cancelToken,
    Options? options,
    ProgressCallback? progressCallback,
    ProgressCallback? receiveCallback,
    AppResponseDecoder<T>? decoder,
  }) {
    return request<T>(
      url,
      'DELETE',
      data: data,
      queryParams: queryParams,
      cancelToken: cancelToken,
      options: options,
      progressCallback: progressCallback,
      receiveCallback: receiveCallback,
      decoder: decoder,
    );
  }

  static Map<String, dynamic> _decodeEnvelope(Object? body) {
    final Object? decoded;
    if (body is String) {
      decoded = jsonDecode(body);
    } else if (body == null) {
      throw const FormatException('Empty response body');
    } else {
      decoded = body;
    }
    if (decoded is! Map) {
      throw const FormatException('Expected a JSON object response');
    }
    return Map<String, dynamic>.from(decoded);
  }

  static AppResponse<T> _dioFailure<T>(DioException error) {
    switch (error.type) {
      case DioExceptionType.cancel:
        return _failure<T>('Request cancelled', AppResponseFailure.cancelled);
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return _failure<T>('Request timed out', AppResponseFailure.timeout);
      case DioExceptionType.badResponse:
        final status = error.response?.statusCode;
        return _failure<T>(
          status == null
              ? 'HTTP request failed'
              : 'HTTP request failed ($status)',
          AppResponseFailure.dio,
        );
      case DioExceptionType.connectionError:
        return _failure<T>('Network connection failed', AppResponseFailure.dio);
      case DioExceptionType.badCertificate:
        return _failure<T>(
          'Invalid server certificate',
          AppResponseFailure.dio,
        );
      case DioExceptionType.unknown:
        return _failure<T>(
          error.error?.toString() ?? error.message ?? 'Unknown network error',
          AppResponseFailure.dio,
        );
    }
  }

  static AppResponse<T> _failure<T>(
    String message,
    AppResponseFailure failure,
  ) {
    return AppResponse<T>(Constant.otherError, message, null, failure: failure);
  }
}
