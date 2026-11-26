// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [DetailPage]
class DetailRoute extends PageRouteInfo<DetailRouteArgs> {
  DetailRoute({
    Key? key,
    required DetailArgs args,
    List<PageRouteInfo>? children,
  }) : super(
         DetailRoute.name,
         args: DetailRouteArgs(key: key, args: args),
         initialChildren: children,
       );

  static const String name = 'DetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DetailRouteArgs>();
      return DetailPage(key: args.key, args: args.args);
    },
  );
}

class DetailRouteArgs {
  const DetailRouteArgs({this.key, required this.args});

  final Key? key;

  final DetailArgs args;

  @override
  String toString() {
    return 'DetailRouteArgs{key: $key, args: $args}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DetailRouteArgs) return false;
    return key == other.key && args == other.args;
  }

  @override
  int get hashCode => key.hashCode ^ args.hashCode;
}

/// generated route for
/// [LoginRegisterPage]
class LoginRegisterRoute extends PageRouteInfo<void> {
  const LoginRegisterRoute({List<PageRouteInfo>? children})
    : super(LoginRegisterRoute.name, initialChildren: children);

  static const String name = 'LoginRegisterRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginRegisterPage();
    },
  );
}

/// generated route for
/// [MainPage]
class MainRoute extends PageRouteInfo<void> {
  const MainRoute({List<PageRouteInfo>? children})
    : super(MainRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MainPage();
    },
  );
}

/// generated route for
/// [MyColllectPage]
class MyColllectRoute extends PageRouteInfo<void> {
  const MyColllectRoute({List<PageRouteInfo>? children})
    : super(MyColllectRoute.name, initialChildren: children);

  static const String name = 'MyColllectRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MyColllectPage();
    },
  );
}

/// generated route for
/// [MySharedPage]
class MySharedRoute extends PageRouteInfo<void> {
  const MySharedRoute({List<PageRouteInfo>? children})
    : super(MySharedRoute.name, initialChildren: children);

  static const String name = 'MySharedRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MySharedPage();
    },
  );
}

/// generated route for
/// [MyTodoListPage]
class MyTodoListRoute extends PageRouteInfo<void> {
  const MyTodoListRoute({List<PageRouteInfo>? children})
    : super(MyTodoListRoute.name, initialChildren: children);

  static const String name = 'MyTodoListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MyTodoListPage();
    },
  );
}

/// generated route for
/// [SearchPage]
class SearchRoute extends PageRouteInfo<void> {
  const SearchRoute({List<PageRouteInfo>? children})
    : super(SearchRoute.name, initialChildren: children);

  static const String name = 'SearchRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SearchPage();
    },
  );
}

/// generated route for
/// [SearchResultPage]
class SearchResultRoute extends PageRouteInfo<SearchResultRouteArgs> {
  SearchResultRoute({
    Key? key,
    required SearchResultArgs args,
    List<PageRouteInfo>? children,
  }) : super(
         SearchResultRoute.name,
         args: SearchResultRouteArgs(key: key, args: args),
         initialChildren: children,
       );

  static const String name = 'SearchResultRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SearchResultRouteArgs>();
      return SearchResultPage(key: args.key, args: args.args);
    },
  );
}

class SearchResultRouteArgs {
  const SearchResultRouteArgs({this.key, required this.args});

  final Key? key;

  final SearchResultArgs args;

  @override
  String toString() {
    return 'SearchResultRouteArgs{key: $key, args: $args}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SearchResultRouteArgs) return false;
    return key == other.key && args == other.args;
  }

  @override
  int get hashCode => key.hashCode ^ args.hashCode;
}

/// generated route for
/// [SettingPage]
class SettingRoute extends PageRouteInfo<void> {
  const SettingRoute({List<PageRouteInfo>? children})
    : super(SettingRoute.name, initialChildren: children);

  static const String name = 'SettingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingPage();
    },
  );
}
