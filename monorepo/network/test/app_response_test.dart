import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:network/bean/app_response.dart';
import 'package:network/bean/article_data_entity.dart';
import 'package:network/bean/banner_entity.dart';
import 'package:network/bean/my_shared_data_entity.dart';
import 'package:network/bean/my_todo_data_entity.dart';
import 'package:network/bean/project_category_entity.dart';
import 'package:network/bean/project_list_data_entity.dart';
import 'package:network/bean/user_info_entity.dart';

void main() {
  group('DTO JSON round trips', () {
    test('article page and ChangeNotifier item preserve nested data', () {
      final item = ArticleItemEntity.fromJson(<String, dynamic>{
        'id': '42',
        'title': 'A title',
        'author': 'author',
        'collect': 1,
      });
      var notifications = 0;
      item.addListener(() => notifications++);
      expect(item.collect, isTrue);
      expect(item.toJson()['collect'], isTrue);
      item.collect = false;

      expect(item.collect, isFalse);
      expect(notifications, 1);

      final page = ArticleDataEntity.fromJson(<String, dynamic>{
        'curPage': '1',
        'datas': <dynamic>[item.toJson()],
        'over': 0,
        'pageCount': '4',
        'size': '20',
        'total': '80',
      });
      final restored = ArticleDataEntity.fromJson(
        Map<String, dynamic>.from(jsonDecode(jsonEncode(page))),
      );

      expect(restored.curPage, 1);
      expect(restored.over, isFalse);
      expect(restored.pageCount, 4);
      expect(restored.datas.single.id, 42);
      expect(restored.datas.single.title, 'A title');
      expect(restored.datas.single.author, 'author');
      expect(restored.datas.single.collect, isFalse);
      expect(restored.datas.single.toJson()['collect'], isFalse);
      expect(restored.copyWith(curPage: 2).curPage, 2);
    });

    test('numeric strings and 0/1 booleans are accepted throughout DTOs', () {
      final user = UserInfoEntity.fromJson(<String, dynamic>{
        'admin': '1',
        'coinCount': '36',
        'collectIds': <dynamic>['1', 2, '3.0'],
      });
      final category = ProjectCategoryEntity.fromJson(<String, dynamic>{
        'id': '9',
        'userControlSetTop': 0,
      });
      final project = ProjectListDataEntity.fromJson(<String, dynamic>{
        'curPage': '1',
        'over': '0',
        'datas': <dynamic>[
          <String, dynamic>{'id': '10', 'collect': 1, 'type': '2'},
        ],
      });
      final shared = MySharedDataEntity.fromJson(<String, dynamic>{
        'coinInfo': <String, dynamic>{'coinCount': '8'},
        'shareArticles': <String, dynamic>{
          'over': 1,
          'datas': <dynamic>[
            <String, dynamic>{'id': '11'},
          ],
        },
      });
      final todo = MyTodoDataEntity.fromJson(<String, dynamic>{
        'over': '1',
        'datas': <dynamic>[
          <String, dynamic>{'id': '12', 'status': '2'},
        ],
      });

      expect(user.admin, isTrue);
      expect(user.coinCount, 36);
      expect(user.collectIds, <int>[1, 2, 3]);
      expect(category.id, 9);
      expect(category.userControlSetTop, isFalse);
      expect(project.curPage, 1);
      expect(project.over, isFalse);
      expect(project.datas.single.id, 10);
      expect(project.datas.single.collect, isTrue);
      expect(project.datas.single.type, 2);
      expect(shared.coinInfo.coinCount, 8);
      expect(shared.shareArticles.over, isTrue);
      expect(shared.shareArticles.datas.single.id, 11);
      expect(todo.over, isTrue);
      expect(todo.datas.single.id, 12);
      expect(todo.datas.single.status, 2);
    });

    test('missing fields retain safe defaults and nullable fields', () {
      final item = ArticleItemEntity.fromJson(<String, dynamic>{});
      final user = UserInfoEntity.fromJson(<String, dynamic>{});

      expect(item.id, 0);
      expect(item.collect, isFalse);
      expect(item.author, isNull);
      expect(item.type, isNull);
      expect(item.tags, isEmpty);
      expect(user.password, '');
      expect(user.collectIds, isEmpty);
      expect(user.admin, isFalse);
    });
  });

  group('AppResponse', () {
    test('decodes a root list with an explicit typed decoder', () {
      final response = AppResponse<List<BannerEntity>>.fromJson(
        <String, dynamic>{
          'errorCode': 0,
          'errorMsg': '',
          'data': <dynamic>[
            <String, dynamic>{'id': '7', 'title': 'Banner'},
          ],
        },
        decoder: (json) => (json as List)
            .map(
              (item) =>
                  BannerEntity.fromJson(Map<String, dynamic>.from(item as Map)),
            )
            .toList(),
      );

      expect(response.isSuccessful, isTrue);
      expect(response.data, hasLength(1));
      expect(response.data!.single.id, 7);
      expect(response.data!.single.title, 'Banner');
    });

    test('handles String and dynamic data without a decoder', () {
      final stringResponse = AppResponse<String>.fromJson(<String, dynamic>{
        'errorCode': 0,
        'data': 42,
      });
      final dynamicResponse = AppResponse<dynamic>.fromJson(<String, dynamic>{
        'errorCode': 0,
        'data': <String, dynamic>{'ok': true},
      });

      expect(stringResponse.data, '42');
      expect(stringResponse.isSuccessful, isTrue);
      expect(dynamicResponse.data, <String, dynamic>{'ok': true});
    });

    test('returns an identifiable failure for a missing decoder', () {
      final response = AppResponse<BannerEntity>.fromJson(<String, dynamic>{
        'errorCode': 0,
        'data': <String, dynamic>{'id': 1},
      });

      expect(response.isSuccessful, isFalse);
      expect(response.data, isNull);
      expect(response.failure, AppResponseFailure.missingDecoder);
      expect(response.errorMsg, contains('Missing response decoder'));
    });

    test('returns an identifiable failure when the decoder throws', () {
      final response = AppResponse<BannerEntity>.fromJson(
        <String, dynamic>{'errorCode': 0, 'data': 'not an object'},
        decoder: (json) => BannerEntity.fromJson(json as Map<String, dynamic>),
      );

      expect(response.isSuccessful, isFalse);
      expect(response.failure, AppResponseFailure.parse);
      expect(response.errorMsg, contains('Failed to decode'));
    });

    test('accepts a numeric-string envelope code', () {
      final response = AppResponse<String>.fromJson(<String, dynamic>{
        'errorCode': '0',
        'data': 'ok',
      });

      expect(response.isSuccessful, isTrue);
    });
  });
}
