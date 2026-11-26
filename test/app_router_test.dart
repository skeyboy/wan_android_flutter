import 'dart:async';

import 'package:base/routes/route_info.dart' as base_routes;
import 'package:base/routes/route_info.dart' show DetailArgs, SearchResultArgs;
import 'package:flutter_test/flutter_test.dart';
import 'package:wan_android_flutter/router/app_router.dart';
import 'package:wan_android_flutter/router/route_pages.dart';

void main() {
  test('typed routes preserve their arguments', () async {
    final detail = DetailRoute(
      args: const DetailArgs(
        link: 'https://example.com/article',
        title: 'Article',
      ),
    );
    final search = SearchResultRoute(
      args: const SearchResultArgs(keyword: 'Flutter'),
    );

    final detailArgs = detail.args as DetailRouteArgs;
    final searchArgs = search.args as SearchResultRouteArgs;

    expect(detailArgs.args.link, 'https://example.com/article');
    expect(detailArgs.args.title, 'Article');
    expect(detail.routeName, DetailRoute.name);
    expect(searchArgs.args.keyword, 'Flutter');
    expect(search.routeName, SearchResultRoute.name);

    final detailRouter = AppRouter();
    addTearDown(detailRouter.dispose);
    unawaited(detailRouter.push(detail));
    await Future<void>.delayed(Duration.zero);
    final detailPage = detailRouter.stack.last.child as DetailPage;
    expect(detailPage.args.link, 'https://example.com/article');
    expect(detailPage.args.title, 'Article');

    final searchRouter = AppRouter();
    addTearDown(searchRouter.dispose);
    unawaited(searchRouter.push(search));
    await Future<void>.delayed(Duration.zero);
    final searchPage = searchRouter.stack.last.child as SearchResultPage;
    expect(searchPage.args.keyword, 'Flutter');
  });

  test('feature route requests build pages through the root router', () async {
    final detailRouter = AppRouter();
    addTearDown(detailRouter.dispose);

    unawaited(
      detailRouter.push(
        base_routes.DetailRoute(
          link: 'https://example.com/article',
          title: 'Article',
        ),
      ),
    );
    await Future<void>.delayed(Duration.zero);

    expect(detailRouter.current.name, base_routes.DetailRoute.name);
    final detail = detailRouter.stack.last.child;
    expect(detail, isA<DetailPage>());
    final detailPage = detail as DetailPage;
    expect(detailPage.args.link, 'https://example.com/article');
    expect(detailPage.args.title, 'Article');

    final searchRouter = AppRouter();
    addTearDown(searchRouter.dispose);

    unawaited(
      searchRouter.push(base_routes.SearchResultRoute(keyword: 'Flutter')),
    );
    await Future<void>.delayed(Duration.zero);

    expect(searchRouter.current.name, base_routes.SearchResultRoute.name);
    final search = searchRouter.stack.last.child;
    expect(search, isA<SearchResultPage>());
    expect((search as SearchResultPage).args.keyword, 'Flutter');
  });

  test('router paths are unique', () {
    final paths = AppRouter().routes.map((route) => route.path).toList();

    expect(paths.toSet().length, paths.length);
  });
}
