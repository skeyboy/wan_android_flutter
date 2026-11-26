import 'package:network/api.dart';
import 'package:network/bean/app_response.dart';
import 'package:network/bean/article_data_entity.dart';
import 'package:network/bean/banner_entity.dart';
import 'package:network/bean/hot_keyword_entity.dart';
import 'package:network/bean/my_shared_data_entity.dart';
import 'package:network/bean/my_todo_data_entity.dart';
import 'package:network/bean/project_category_entity.dart';
import 'package:network/bean/project_list_data_entity.dart';
import 'package:network/bean/user_info_entity.dart';
import 'package:network/bean/user_tool_entity.dart';
import 'package:network/request_util.dart';

/// Typed access to every WanAndroid endpoint used by the application.
class WanRepository {
  final HttpGo httpGo;

  WanRepository(this.httpGo);

  static ArticleDataEntity _decodeArticleData(Object? json) =>
      ArticleDataEntity.fromJson(_asMap(json));

  static ArticleItemEntity _decodeArticleItem(Object? json) =>
      ArticleItemEntity.fromJson(_asMap(json));

  static List<ArticleItemEntity> _decodeArticles(Object? json) =>
      _decodeList(json, _decodeArticleItem);

  static BannerEntity _decodeBanner(Object? json) =>
      BannerEntity.fromJson(_asMap(json));

  static List<BannerEntity> _decodeBanners(Object? json) =>
      _decodeList(json, _decodeBanner);

  static UserInfoEntity _decodeUserInfo(Object? json) =>
      UserInfoEntity.fromJson(_asMap(json));

  static ProjectCategoryEntity _decodeCategory(Object? json) =>
      ProjectCategoryEntity.fromJson(_asMap(json));

  static List<ProjectCategoryEntity> _decodeCategories(Object? json) =>
      _decodeList(json, _decodeCategory);

  static ProjectListDataEntity _decodeProjectArticles(Object? json) =>
      ProjectListDataEntity.fromJson(_asMap(json));

  static HotKeywordEntity _decodeHotKeyword(Object? json) =>
      HotKeywordEntity.fromJson(_asMap(json));

  static List<HotKeywordEntity> _decodeHotKeywords(Object? json) =>
      _decodeList(json, _decodeHotKeyword);

  static UserToolEntity _decodeWebsite(Object? json) =>
      UserToolEntity.fromJson(_asMap(json));

  static List<UserToolEntity> _decodeWebsites(Object? json) =>
      _decodeList(json, _decodeWebsite);

  static MySharedDataEntity _decodeSharedArticles(Object? json) =>
      MySharedDataEntity.fromJson(_asMap(json));

  static MyTodoDataEntity _decodeTodos(Object? json) =>
      MyTodoDataEntity.fromJson(_asMap(json));

  static dynamic _decodeDynamic(Object? json) => json;

  Future<AppResponse<ArticleDataEntity>> homeArticles(int page) {
    return httpGo.get<ArticleDataEntity>(
      '${Api.homePageArticle}$page/json',
      decoder: _decodeArticleData,
    );
  }

  Future<AppResponse<List<ArticleItemEntity>>> topArticles() {
    return httpGo.get<List<ArticleItemEntity>>(
      Api.topArticle,
      decoder: _decodeArticles,
    );
  }

  Future<AppResponse<List<BannerEntity>>> banners() {
    return httpGo.get<List<BannerEntity>>(Api.banner, decoder: _decodeBanners);
  }

  Future<AppResponse<UserInfoEntity>> login(String username, String password) {
    return httpGo.post<UserInfoEntity>(
      Api.login,
      data: <String, dynamic>{'username': username, 'password': password},
      decoder: _decodeUserInfo,
    );
  }

  Future<AppResponse<UserInfoEntity>> register(
    String username,
    String password,
    String repassword,
  ) {
    return httpGo.post<UserInfoEntity>(
      Api.register,
      data: <String, dynamic>{
        'username': username,
        'password': password,
        'repassword': repassword,
      },
      decoder: _decodeUserInfo,
    );
  }

  Future<AppResponse<dynamic>> logout() {
    return httpGo.get<dynamic>(Api.logout, decoder: _decodeDynamic);
  }

  Future<AppResponse<List<ProjectCategoryEntity>>> projectCategories() {
    return httpGo.get<List<ProjectCategoryEntity>>(
      Api.projectCategory,
      decoder: _decodeCategories,
    );
  }

  Future<AppResponse<ProjectListDataEntity>> projectArticles(
    int page,
    int categoryId,
  ) {
    return httpGo.get<ProjectListDataEntity>(
      '${Api.projectList}$page/json',
      queryParams: <String, dynamic>{'cid': categoryId},
      decoder: _decodeProjectArticles,
    );
  }

  Future<AppResponse<ArticleDataEntity>> searchArticles(
    int page,
    String keyword,
  ) {
    return httpGo.post<ArticleDataEntity>(
      '${Api.searchForKeyword}$page/json',
      data: <String, dynamic>{'k': keyword},
      decoder: _decodeArticleData,
    );
  }

  Future<AppResponse<ArticleDataEntity>> plazaArticles(int page) {
    return httpGo.get<ArticleDataEntity>(
      '${Api.plazaArticleList}$page/json',
      decoder: _decodeArticleData,
    );
  }

  Future<AppResponse<dynamic>> collectArticle(int id) {
    return httpGo.post<dynamic>(
      '${Api.collectArticle}$id/json',
      decoder: _decodeDynamic,
    );
  }

  Future<AppResponse<dynamic>> uncollectArticle(int id) {
    return httpGo.post<dynamic>(
      '${Api.uncollectArticel}$id/json',
      decoder: _decodeDynamic,
    );
  }

  Future<AppResponse<List<HotKeywordEntity>>> hotKeywords() {
    return httpGo.get<List<HotKeywordEntity>>(
      Api.hotKeywords,
      decoder: _decodeHotKeywords,
    );
  }

  Future<AppResponse<ArticleDataEntity>> collectedArticles(int page) {
    return httpGo.get<ArticleDataEntity>(
      '${Api.collectList}$page/json',
      decoder: _decodeArticleData,
    );
  }

  Future<AppResponse<List<UserToolEntity>>> collectedWebsites() {
    return httpGo.get<List<UserToolEntity>>(
      Api.collectWebaddressList,
      decoder: _decodeWebsites,
    );
  }

  Future<AppResponse<MySharedDataEntity>> sharedArticles(int page) {
    return httpGo.get<MySharedDataEntity>(
      '${Api.sharedList}$page/json',
      decoder: _decodeSharedArticles,
    );
  }

  Future<AppResponse<dynamic>> shareArticle(String title, String link) {
    return httpGo.post<dynamic>(
      Api.shareArticle,
      data: <String, dynamic>{'title': title, 'link': link},
      decoder: _decodeDynamic,
    );
  }

  Future<AppResponse<MyTodoDataEntity>> todos(int page) {
    return httpGo.get<MyTodoDataEntity>(
      '${Api.todoList}$page/json',
      decoder: _decodeTodos,
    );
  }

  static Map<String, dynamic> _asMap(Object? json) {
    if (json is Map<String, dynamic>) return json;
    if (json is Map) return Map<String, dynamic>.from(json);
    throw TypeError();
  }

  static List<T> _decodeList<T>(Object? json, T Function(Object?) itemDecoder) {
    if (json is! List) throw TypeError();
    return json.map(itemDecoder).toList();
  }
}
