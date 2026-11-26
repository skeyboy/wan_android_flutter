import 'package:base/routes/route_info.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('feature route requests carry typed arguments', () {
    final detail = DetailRoute(link: 'https://example.com', title: 'Article');
    final search = SearchResultRoute(keyword: 'Flutter');

    expect(detail.routeName, DetailRoute.name);
    expect(detail.args, isA<DetailArgs>());
    expect(detail.args!.link, 'https://example.com');
    expect(detail.args!.title, 'Article');
    expect(search.routeName, SearchResultRoute.name);
    expect(search.args, isA<SearchResultArgs>());
    expect(search.args!.keyword, 'Flutter');
  });

  test('private route requests use stable feature names', () {
    expect(const MyColllectRoute().routeName, MyColllectRoute.name);
    expect(const MySharedRoute().routeName, MySharedRoute.name);
    expect(const MyTodoListRoute().routeName, MyTodoListRoute.name);
    expect(const SettingRoute().routeName, SettingRoute.name);
    expect(const LoginRegisterRoute().routeName, LoginRegisterRoute.name);
  });
}
