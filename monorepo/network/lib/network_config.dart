import 'package:base/constants/constants.dart';

/// Immutable configuration for a Dio instance.
class NetworkConfig {
  final String baseUrl;
  final Duration connectTimeout;
  final Duration receiveTimeout;
  final Duration sendTimeout;
  final bool enableLogging;

  const NetworkConfig({
    this.baseUrl = Constant.baseUrl,
    this.connectTimeout = const Duration(seconds: 10),
    this.receiveTimeout = const Duration(seconds: 10),
    this.sendTimeout = const Duration(seconds: 10),
    this.enableLogging = false,
  });

  /// Reads compile-time configuration without changing global mutable state.
  const NetworkConfig.fromEnvironment({
    this.baseUrl = const String.fromEnvironment(
      'WAN_BASE_URL',
      defaultValue: Constant.baseUrl,
    ),
    this.connectTimeout = const Duration(seconds: 10),
    this.receiveTimeout = const Duration(seconds: 10),
    this.sendTimeout = const Duration(seconds: 10),
    this.enableLogging = const bool.fromEnvironment(
      'WAN_ENABLE_LOGGING',
      defaultValue: false,
    ),
  });
}
