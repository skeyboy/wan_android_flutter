import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network/app_services.dart';
import 'package:network/request_util.dart';
import 'package:network/session_storage.dart';
import 'package:network/user.dart';
import 'package:network/wan_repository.dart';
import 'package:provider/provider.dart';
import 'package:wan_android_flutter/app.dart';

class _MemoryStorage implements SessionStorage {
  @override
  String? read(String key) => null;

  @override
  void remove(String key) {}

  @override
  void write(String key, String value) {}
}

class _AppAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final Object? data;
    if (options.path.contains('banner/json') ||
        options.path.contains('article/top/json')) {
      data = <dynamic>[];
    } else if (options.path.contains('project/tree/json')) {
      data = <dynamic>[
        <String, dynamic>{'id': 1, 'name': '项目'},
      ];
    } else if (options.path.contains('article/list/') ||
        options.path.contains('project/list/')) {
      data = <String, dynamic>{'datas': <dynamic>[], 'over': true};
    } else {
      data = null;
    }
    return ResponseBody.fromString(
      jsonEncode(<String, dynamic>{'errorCode': 0, 'data': data}),
      200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  testWidgets('app starts on home and opens the mine tab', (tester) async {
    final user = User(storage: _MemoryStorage());
    final dio = Dio(BaseOptions(baseUrl: 'https://example.test'))
      ..httpClientAdapter = _AppAdapter();
    final httpGo = HttpGo(dio: dio);
    final services = AppServices(
      user: user,
      httpGo: httpGo,
      repository: WanRepository(httpGo),
    );

    await tester.pumpWidget(
      Provider<AppServices>.value(value: services, child: const MyApp()),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('首页'), findsWidgets);
    final navigation = tester.widget<BottomNavigationBar>(
      find.byType(BottomNavigationBar),
    );
    expect(navigation.items, hasLength(4));

    await tester.tap(find.text('我的'));
    await tester.pumpAndSettle();

    expect(find.text('登录/注册'), findsOneWidget);
    expect(find.text('我的收藏'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
