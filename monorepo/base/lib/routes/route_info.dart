import 'package:auto_route/auto_route.dart';

class DetailArgs {
  const DetailArgs({required this.link, required this.title});

  final String link;
  final String title;
}

class SearchResultArgs {
  const SearchResultArgs({required this.keyword});

  final String keyword;
}

class MainRoute extends PageRouteInfo<void> {
  const MainRoute() : super(MainRoute.name);

  static const String name = 'MainRoute';
}

class DetailRoute extends PageRouteInfo<DetailArgs> {
  DetailRoute({required this.link, required this.title})
    : super(
        DetailRoute.name,
        args: DetailArgs(link: link, title: title),
      );

  final String link;
  final String title;

  static const String name = 'DetailRoute';
}

class SettingRoute extends PageRouteInfo<void> {
  const SettingRoute() : super(SettingRoute.name);

  static const String name = 'SettingRoute';
}

class MyTodoListRoute extends PageRouteInfo<void> {
  const MyTodoListRoute() : super(MyTodoListRoute.name);

  static const String name = 'MyTodoListRoute';
}

class MySharedRoute extends PageRouteInfo<void> {
  const MySharedRoute() : super(MySharedRoute.name);

  static const String name = 'MySharedRoute';
}

class MyColllectRoute extends PageRouteInfo<void> {
  const MyColllectRoute() : super(MyColllectRoute.name);

  static const String name = 'MyColllectRoute';
}

class SearchRoute extends PageRouteInfo<void> {
  const SearchRoute() : super(SearchRoute.name);

  static const String name = 'SearchRoute';
}

class SearchResultRoute extends PageRouteInfo<SearchResultArgs> {
  SearchResultRoute({required this.keyword})
    : super(SearchResultRoute.name, args: SearchResultArgs(keyword: keyword));

  final String keyword;

  static const String name = 'SearchResultRoute';
}

class LoginRegisterRoute extends PageRouteInfo<void> {
  const LoginRegisterRoute() : super(LoginRegisterRoute.name);

  static const String name = 'LoginRegisterRoute';
}
