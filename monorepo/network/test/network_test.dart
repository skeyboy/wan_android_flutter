import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network/app_services.dart';
import 'package:network/request_util.dart';
import 'package:network/session_storage.dart';
import 'package:network/user.dart';
import 'package:network/wan_repository.dart';

class _MemoryStorage implements SessionStorage {
  @override
  String? read(String key) => null;

  @override
  void remove(String key) {}

  @override
  void write(String key, String value) {}
}

void main() {
  test('AppServices is an immutable collection of injected instances', () {
    final user = User(storage: _MemoryStorage());
    final httpGo = HttpGo(dio: Dio());
    final repository = WanRepository(httpGo);
    final services = AppServices(
      user: user,
      httpGo: httpGo,
      repository: repository,
    );

    expect(services.user, same(user));
    expect(services.httpGo, same(httpGo));
    expect(services.repository, same(repository));
  });
}
