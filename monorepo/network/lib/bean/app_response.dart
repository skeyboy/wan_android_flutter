import 'package:base/constants/constants.dart';

/// Decodes the `data` member of a WanAndroid response into [T].
typedef AppResponseDecoder<T> = T Function(Object? json);

/// Stable failure categories used by [AppResponse] and the HTTP boundary.
enum AppResponseFailure {
  none,
  cancelled,
  timeout,
  dio,
  parse,
  missingDecoder,
  unknown,
}

/// The immutable envelope returned by every WanAndroid endpoint.
class AppResponse<T> {
  final int errorCode;
  final String? errorMsg;
  final T? data;
  final AppResponseFailure failure;

  const AppResponse(
    this.errorCode,
    this.errorMsg,
    this.data, {
    this.failure = AppResponseFailure.none,
  });

  /// Parses an envelope using an explicit decoder for its `data` member.
  ///
  /// [String] and [dynamic] data have safe built-in handling. Other types
  /// require [decoder]; a missing decoder or a decoding error is returned as a
  /// failed response instead of silently producing `null`.
  factory AppResponse.fromJson(
    Map<String, dynamic> json, {
    AppResponseDecoder<T>? decoder,
  }) {
    final errorCode = _readErrorCode(json['errorCode']);
    final rawErrorMsg = json['errorMsg'];
    final errorMsg = rawErrorMsg is String
        ? rawErrorMsg
        : rawErrorMsg?.toString();
    final value = json['data'];
    if (value == null) {
      return AppResponse<T>(
        errorCode,
        errorMsg,
        null,
        failure: errorCode == Constant.successCode
            ? AppResponseFailure.none
            : AppResponseFailure.dio,
      );
    }

    if (decoder == null) {
      if (T == String) {
        return AppResponse<T>(errorCode, errorMsg, value.toString() as T);
      }
      if (T == dynamic) {
        return AppResponse<T>(errorCode, errorMsg, value as T);
      }
      return AppResponse<T>(
        errorCode == Constant.successCode ? Constant.otherError : errorCode,
        'Missing response decoder for $T',
        null,
        failure: AppResponseFailure.missingDecoder,
      );
    }

    try {
      return AppResponse<T>(errorCode, errorMsg, decoder(value));
    } on Object catch (error) {
      return AppResponse<T>(
        errorCode == Constant.successCode ? Constant.otherError : errorCode,
        'Failed to decode $T: $error',
        null,
        failure: AppResponseFailure.parse,
      );
    }
  }

  bool get isSuccessful =>
      errorCode == Constant.successCode && failure == AppResponseFailure.none;

  static int _readErrorCode(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value.trim()) ?? -1;
    return -1;
  }
}
