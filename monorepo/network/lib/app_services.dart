import 'package:flutter/foundation.dart';
import 'package:network/request_util.dart';
import 'package:network/user.dart';
import 'package:network/wan_repository.dart';

/// Immutable service collection created by the composition root and provided
/// to the widget tree. It deliberately contains no lifecycle or HTTP logic.
@immutable
class AppServices {
  final User user;
  final HttpGo httpGo;
  final WanRepository repository;

  const AppServices({
    required this.user,
    required this.httpGo,
    required this.repository,
  });
}
