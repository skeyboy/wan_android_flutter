import 'package:auto_route/auto_route.dart';
import 'package:base/routes/route_info.dart' show DetailArgs, SearchResultArgs;
import 'package:flutter/material.dart';

import 'route_pages.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: MainRoute.page, path: '/', initial: true),
    AutoRoute(page: _detailPage(), path: '/detail'),
    AutoRoute(page: SettingRoute.page, path: '/setting'),
    AutoRoute(page: MyTodoListRoute.page, path: '/my-todos'),
    AutoRoute(page: MySharedRoute.page, path: '/my-shared'),
    AutoRoute(page: MyColllectRoute.page, path: '/my-collect'),
    AutoRoute(page: SearchRoute.page, path: '/search'),
    AutoRoute(page: _searchResultPage(), path: '/search-result'),
    AutoRoute(page: LoginRegisterRoute.page, path: '/login-register'),
  ];

  PageInfo _detailPage() => PageInfo(
    DetailRoute.name,
    builder: (data) {
      final args = data.args;
      if (args is DetailRouteArgs) {
        return DetailPage(key: args.key, args: args.args);
      }
      return DetailPage(args: args as DetailArgs);
    },
  );

  PageInfo _searchResultPage() => PageInfo(
    SearchResultRoute.name,
    builder: (data) {
      final args = data.args;
      if (args is SearchResultRouteArgs) {
        return SearchResultPage(key: args.key, args: args.args);
      }
      return SearchResultPage(args: args as SearchResultArgs);
    },
  );
}
