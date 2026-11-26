// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:network/network.dart' as _i372;
import 'package:wan_android_flutter/di/injection.dart' as _i839;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.factory<_i372.NetworkConfig>(() => appModule.networkConfig());
    gh.lazySingleton<_i372.MmkvSessionStorage>(
      () => appModule.mmkvSessionStorage(),
    );
    gh.lazySingleton<_i372.SessionStorage>(
      () => appModule.sessionStorage(gh<_i372.MmkvSessionStorage>()),
    );
    gh.lazySingleton<_i372.User>(
      () => appModule.user(gh<_i372.SessionStorage>()),
    );
    gh.lazySingleton<_i361.Dio>(() => appModule.dio(gh<_i372.NetworkConfig>()));
    gh.lazySingleton<_i372.HttpGo>(() => appModule.httpGo(gh<_i361.Dio>()));
    gh.lazySingleton<_i372.WanRepository>(
      () => appModule.wanRepository(gh<_i372.HttpGo>()),
    );
    gh.lazySingleton<_i372.AppServices>(
      () => appModule.appServices(
        gh<_i372.User>(),
        gh<_i372.HttpGo>(),
        gh<_i372.WanRepository>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i839.AppModule {}
