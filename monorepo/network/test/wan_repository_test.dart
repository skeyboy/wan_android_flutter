import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network/api.dart';
import 'package:network/request_util.dart';
import 'package:network/wan_repository.dart';

class _ExpectedRequest {
  final String method;
  final String path;
  final Object? body;
  final Object? response;
  final Map<String, dynamic>? query;

  const _ExpectedRequest(
    this.method,
    this.path, {
    this.body,
    required this.response,
    this.query,
  });
}

class _QueueAdapter implements HttpClientAdapter {
  final List<_ExpectedRequest> expected;
  int index = 0;

  _QueueAdapter(this.expected);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final request = expected[index++];
    expect(options.method, request.method);
    expect(options.path, request.path);
    expect(options.data, request.body);
    expect(options.queryParameters, request.query ?? <String, dynamic>{});
    return ResponseBody.fromString(
      jsonEncode(<String, dynamic>{'errorCode': 0, 'data': request.response}),
      200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('WanRepository covers all UI endpoints with typed decoders', () async {
    const articlePage = <String, dynamic>{
      'curPage': '1',
      'over': 0,
      'datas': <dynamic>[
        <String, dynamic>{'id': '1', 'title': 'article'},
      ],
    };
    final adapter = _QueueAdapter(<_ExpectedRequest>[
      const _ExpectedRequest(
        'GET',
        '${Api.homePageArticle}0/json',
        response: articlePage,
      ),
      const _ExpectedRequest(
        'GET',
        Api.topArticle,
        response: <dynamic>[
          <String, dynamic>{'id': '2'},
        ],
      ),
      const _ExpectedRequest(
        'GET',
        Api.banner,
        response: <dynamic>[
          <String, dynamic>{'id': '3'},
        ],
      ),
      const _ExpectedRequest(
        'POST',
        Api.login,
        body: <String, dynamic>{'username': 'alice', 'password': 'secret'},
        response: <String, dynamic>{'id': '12', 'username': 'alice'},
      ),
      const _ExpectedRequest(
        'POST',
        Api.register,
        body: <String, dynamic>{
          'username': 'alice',
          'password': 'secret',
          'repassword': 'secret',
        },
        response: <String, dynamic>{'id': '13', 'username': 'alice'},
      ),
      const _ExpectedRequest('GET', Api.logout, response: null),
      const _ExpectedRequest(
        'GET',
        Api.projectCategory,
        response: <dynamic>[
          <String, dynamic>{'id': '4'},
        ],
      ),
      const _ExpectedRequest(
        'GET',
        '${Api.projectList}1/json',
        query: <String, dynamic>{'cid': 5},
        response: <String, dynamic>{'datas': <dynamic>[]},
      ),
      const _ExpectedRequest(
        'POST',
        '${Api.searchForKeyword}2/json',
        body: <String, dynamic>{'k': 'dart'},
        response: articlePage,
      ),
      const _ExpectedRequest(
        'GET',
        '${Api.plazaArticleList}3/json',
        response: articlePage,
      ),
      const _ExpectedRequest(
        'POST',
        '${Api.collectArticle}6/json',
        response: null,
      ),
      const _ExpectedRequest(
        'POST',
        '${Api.uncollectArticel}7/json',
        response: null,
      ),
      const _ExpectedRequest(
        'GET',
        Api.hotKeywords,
        response: <dynamic>[
          <String, dynamic>{'id': '8'},
        ],
      ),
      const _ExpectedRequest(
        'GET',
        '${Api.collectList}4/json',
        response: articlePage,
      ),
      const _ExpectedRequest(
        'GET',
        Api.collectWebaddressList,
        response: <dynamic>[
          <String, dynamic>{'id': '9'},
        ],
      ),
      const _ExpectedRequest(
        'GET',
        '${Api.sharedList}5/json',
        response: <String, dynamic>{
          'coinInfo': <String, dynamic>{'coinCount': '10'},
          'shareArticles': <String, dynamic>{'datas': <dynamic>[]},
        },
      ),
      const _ExpectedRequest(
        'POST',
        Api.shareArticle,
        body: <String, dynamic>{'title': 'title', 'link': 'https://a.test'},
        response: null,
      ),
      const _ExpectedRequest(
        'GET',
        '${Api.todoList}6/json',
        response: <String, dynamic>{
          'over': 1,
          'datas': <dynamic>[
            <String, dynamic>{'id': '11'},
          ],
        },
      ),
    ]);
    final dio = Dio(BaseOptions(baseUrl: 'https://example.test'))
      ..httpClientAdapter = adapter;
    final repository = WanRepository(HttpGo(dio: dio));

    final home = await repository.homeArticles(0);
    final top = await repository.topArticles();
    final banners = await repository.banners();
    final login = await repository.login('alice', 'secret');
    final register = await repository.register('alice', 'secret', 'secret');
    final logout = await repository.logout();
    final categories = await repository.projectCategories();
    final projects = await repository.projectArticles(1, 5);
    final search = await repository.searchArticles(2, 'dart');
    final plaza = await repository.plazaArticles(3);
    final collect = await repository.collectArticle(6);
    final uncollect = await repository.uncollectArticle(7);
    final hot = await repository.hotKeywords();
    final collected = await repository.collectedArticles(4);
    final websites = await repository.collectedWebsites();
    final shared = await repository.sharedArticles(5);
    final share = await repository.shareArticle('title', 'https://a.test');
    final todos = await repository.todos(6);

    expect(adapter.index, adapter.expected.length);
    expect(home.isSuccessful, isTrue, reason: home.errorMsg ?? 'home');
    expect(top.isSuccessful, isTrue, reason: top.errorMsg ?? 'top');
    expect(home.data!.datas.single.id, 1);
    expect(top.data!.single.id, 2);
    expect(banners.data!.single.id, 3);
    expect(login.data!.username, 'alice');
    expect(register.data!.username, 'alice');
    expect(logout.isSuccessful, isTrue);
    expect(categories.data!.single.id, 4);
    expect(projects.data!.datas, isEmpty);
    expect(search.isSuccessful, isTrue);
    expect(plaza.isSuccessful, isTrue);
    expect(collect.isSuccessful, isTrue);
    expect(uncollect.isSuccessful, isTrue);
    expect(hot.data!.single.id, 8);
    expect(collected.isSuccessful, isTrue);
    expect(websites.data!.single.id, 9);
    expect(shared.data!.coinInfo.coinCount, 10);
    expect(share.isSuccessful, isTrue);
    expect(todos.data!.over, isTrue);
    expect(todos.data!.datas.single.id, 11);
  });
}
