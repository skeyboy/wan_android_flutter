import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:network/network.dart';

import 'injection.config.dart';

final GetIt getIt = GetIt.instance;

@module
abstract class AppModule {
  @Injectable()
  NetworkConfig networkConfig() => const NetworkConfig.fromEnvironment();

  @lazySingleton
  Dio dio(NetworkConfig config) => DioFactory.create(config);

  @lazySingleton
  HttpGo httpGo(Dio dio) => HttpGo(dio: dio);

  @lazySingleton
  MmkvSessionStorage mmkvSessionStorage() => MmkvSessionStorage();

  @lazySingleton
  SessionStorage sessionStorage(MmkvSessionStorage storage) => storage;

  @lazySingleton
  User user(SessionStorage storage) => User(storage: storage);

  @lazySingleton
  WanRepository wanRepository(HttpGo httpGo) => WanRepository(httpGo);

  @lazySingleton
  AppServices appServices(User user, HttpGo httpGo, WanRepository repository) =>
      AppServices(user: user, httpGo: httpGo, repository: repository);
}

@InjectableInit()
GetIt configureDependencies() => getIt.init();
