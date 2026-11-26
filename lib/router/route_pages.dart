import 'package:auto_route/auto_route.dart';
import 'package:base/routes/route_info.dart';
import 'package:base_widgets/pages/detail_page.dart' as detail_feature;
import 'package:base_widgets/pages/login_register_page.dart' as login_feature;
import 'package:base_widgets/pages/my_colllect_page.dart' as collect_feature;
import 'package:base_widgets/pages/my_shared_page.dart' as shared_feature;
import 'package:base_widgets/pages/my_todo_page.dart' as todo_feature;
import 'package:base_widgets/pages/search_page.dart' as search_feature;
import 'package:base_widgets/pages/search_result_page.dart'
    as search_result_feature;
import 'package:base_widgets/pages/setting_page.dart' as setting_feature;
import 'package:flutter/material.dart';
import 'package:main_page/main_page.dart' as main_feature;

@RoutePage()
class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) => const main_feature.MainPage();
}

@RoutePage()
class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.args});

  final DetailArgs args;

  @override
  Widget build(BuildContext context) =>
      detail_feature.DetailPage(link: args.link, title: args.title);
}

@RoutePage()
class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) => const setting_feature.SettingPage();
}

@RoutePage()
class MyTodoListPage extends StatelessWidget {
  const MyTodoListPage({super.key});

  @override
  Widget build(BuildContext context) => const todo_feature.MyTodoListPage();
}

@RoutePage()
class MySharedPage extends StatelessWidget {
  const MySharedPage({super.key});

  @override
  Widget build(BuildContext context) => const shared_feature.MySharedPage();
}

@RoutePage()
class MyColllectPage extends StatelessWidget {
  const MyColllectPage({super.key});

  @override
  Widget build(BuildContext context) => const collect_feature.MyColllectPage();
}

@RoutePage()
class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) => const search_feature.SearchPage();
}

@RoutePage()
class SearchResultPage extends StatelessWidget {
  const SearchResultPage({super.key, required this.args});

  final SearchResultArgs args;

  @override
  Widget build(BuildContext context) =>
      search_result_feature.SearchResultPage(keyword: args.keyword);
}

@RoutePage()
class LoginRegisterPage extends StatelessWidget {
  const LoginRegisterPage({super.key});

  @override
  Widget build(BuildContext context) => const login_feature.LoginRegisterPage();
}
