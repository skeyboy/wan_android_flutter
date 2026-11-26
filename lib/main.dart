import 'package:base/utils/error_handle.dart';
import 'package:base/utils/log_util.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mmkv/mmkv.dart';
import 'package:network/network.dart';
import 'package:provider/provider.dart';
import 'package:url_strategy/url_strategy.dart';

import 'app.dart';
import 'di/injection.dart';

Future<void> main() async {
  handleError(() async {
    WidgetsFlutterBinding.ensureInitialized();

    final rootDir = await MMKV.initialize();
    WanLog.i('mmkv rootDir: $rootDir');

    configureDependencies();

    final user = getIt<User>();
    final httpGo = getIt<HttpGo>();
    user.loadFromLocal();
    await httpGo.initialize();
    httpGo.onSessionExpired = user.logout;

    if (kIsWeb) {
      setPathUrlStrategy();
    }

    final services = getIt<AppServices>();
    runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<User>.value(value: user),
          Provider<AppServices>.value(value: services),
        ],
        child: const MyApp(),
      ),
    );
  });
}
