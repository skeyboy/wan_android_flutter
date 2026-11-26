import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_page/mine_page.dart';
import 'package:network/app_services.dart';
import 'package:network/bean/user_info_entity.dart';
import 'package:network/dio_factory.dart';
import 'package:network/network_config.dart';
import 'package:network/request_util.dart';
import 'package:network/session_storage.dart';
import 'package:network/user.dart';
import 'package:network/wan_repository.dart';
import 'package:provider/provider.dart';

class _MemoryStorage implements SessionStorage {
  final Map<String, String> values = <String, String>{};

  @override
  String? read(String key) => values[key];

  @override
  void remove(String key) => values.remove(key);

  @override
  void write(String key, String value) => values[key] = value;
}

void main() {
  testWidgets('mine page reacts to injected user session changes', (
    tester,
  ) async {
    final user = User(storage: _MemoryStorage());
    final httpGo = HttpGo(dio: DioFactory.create(const NetworkConfig()));
    final services = AppServices(
      user: user,
      httpGo: httpGo,
      repository: WanRepository(httpGo),
    );

    await tester.pumpWidget(
      Provider<AppServices>.value(
        value: services,
        child: const MaterialApp(home: MinePage()),
      ),
    );

    expect(find.text('登录/注册'), findsOneWidget);
    expect(find.text('积分：--'), findsOneWidget);
    expect(find.text('我的收藏'), findsOneWidget);
    expect(find.text('我的分享'), findsOneWidget);
    expect(find.text('我的待办'), findsOneWidget);
    expect(find.text('系统设置'), findsOneWidget);

    user.loginSuccess(
      UserInfoEntity()
        ..username = 'alice'
        ..coinCount = 36,
    );
    await tester.pump();

    expect(find.text('alice'), findsOneWidget);
    expect(find.text('积分：36'), findsOneWidget);

    user.logout();
    await tester.pump();

    expect(find.text('登录/注册'), findsOneWidget);
    expect(find.text('积分：--'), findsOneWidget);
  });
}
