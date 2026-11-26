import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';
import 'package:wan_android_flutter/di/injection.dart';

void main() {
  setUp(() {
    configureDependencies();
  });

  tearDown(() async {
    await getIt.reset();
  });

  test('network dependencies are registered as lazy singletons', () {
    expectLazySingleton<Dio>();
    expectLazySingleton<HttpGo>();
    expectLazySingleton<MmkvSessionStorage>();
    expectLazySingleton<SessionStorage>();
    expectLazySingleton<User>();
    expectLazySingleton<WanRepository>();
    expectLazySingleton<AppServices>();

    expect(getIt<NetworkConfig>(), isA<NetworkConfig>());
  });

  test('session storage abstraction shares the MMKV implementation', () {
    expect(getIt<SessionStorage>(), same(getIt<MmkvSessionStorage>()));
  });

  test('AppServices uses the same instances as GetIt', () {
    final services = getIt<AppServices>();

    expect(services.user, same(getIt<User>()));
    expect(services.httpGo, same(getIt<HttpGo>()));
    expect(services.repository, same(getIt<WanRepository>()));
  });
}

void expectLazySingleton<T extends Object>() {
  final instance = getIt<T>();

  expect(getIt<T>(), same(instance), reason: '$T must be a lazy singleton');
}
