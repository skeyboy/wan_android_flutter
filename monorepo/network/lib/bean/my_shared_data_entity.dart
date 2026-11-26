import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:network/bean/article_data_entity.dart';
import 'package:network/bean/json_converters.dart';

part 'my_shared_data_entity.g.dart';

@JsonSerializable()
class MySharedDataEntity {
  @JsonKey(defaultValue: MySharedDataCoinInfo.new)
  MySharedDataCoinInfo coinInfo = MySharedDataCoinInfo();
  @JsonKey(defaultValue: MySharedDataShareArticles.new)
  MySharedDataShareArticles shareArticles = MySharedDataShareArticles();

  MySharedDataEntity();

  factory MySharedDataEntity.fromJson(Map<String, dynamic> json) =>
      _$MySharedDataEntityFromJson(json);

  Map<String, dynamic> toJson() => _$MySharedDataEntityToJson(this);

  @override
  String toString() => jsonEncode(this);
}

@JsonSerializable()
class MySharedDataCoinInfo {
  @IntConverter()
  int coinCount = 0;
  @IntConverter()
  int level = 0;
  @JsonKey(defaultValue: '')
  String nickname = '';
  @JsonKey(defaultValue: '')
  String rank = '';
  @IntConverter()
  int userId = 0;
  @JsonKey(defaultValue: '')
  String username = '';

  MySharedDataCoinInfo();

  factory MySharedDataCoinInfo.fromJson(Map<String, dynamic> json) =>
      _$MySharedDataCoinInfoFromJson(json);

  Map<String, dynamic> toJson() => _$MySharedDataCoinInfoToJson(this);

  @override
  String toString() => jsonEncode(this);
}

@JsonSerializable()
class MySharedDataShareArticles {
  @IntConverter()
  int curPage = 0;
  @JsonKey(defaultValue: <ArticleItemEntity>[])
  List<ArticleItemEntity> datas = <ArticleItemEntity>[];
  @IntConverter()
  int offset = 0;
  @BoolConverter()
  bool over = false;
  @IntConverter()
  int pageCount = 0;
  @IntConverter()
  int size = 0;
  @IntConverter()
  int total = 0;

  MySharedDataShareArticles();

  factory MySharedDataShareArticles.fromJson(Map<String, dynamic> json) =>
      _$MySharedDataShareArticlesFromJson(json);

  Map<String, dynamic> toJson() => _$MySharedDataShareArticlesToJson(this);

  @override
  String toString() => jsonEncode(this);
}

extension MySharedDataEntityExtension on MySharedDataEntity {
  MySharedDataEntity copyWith({
    MySharedDataCoinInfo? coinInfo,
    MySharedDataShareArticles? shareArticles,
  }) {
    return MySharedDataEntity()
      ..coinInfo = coinInfo ?? this.coinInfo
      ..shareArticles = shareArticles ?? this.shareArticles;
  }
}

extension MySharedDataCoinInfoExtension on MySharedDataCoinInfo {
  MySharedDataCoinInfo copyWith({
    int? coinCount,
    int? level,
    String? nickname,
    String? rank,
    int? userId,
    String? username,
  }) {
    return MySharedDataCoinInfo()
      ..coinCount = coinCount ?? this.coinCount
      ..level = level ?? this.level
      ..nickname = nickname ?? this.nickname
      ..rank = rank ?? this.rank
      ..userId = userId ?? this.userId
      ..username = username ?? this.username;
  }
}

extension MySharedDataShareArticlesExtension on MySharedDataShareArticles {
  MySharedDataShareArticles copyWith({
    int? curPage,
    List<ArticleItemEntity>? datas,
    int? offset,
    bool? over,
    int? pageCount,
    int? size,
    int? total,
  }) {
    return MySharedDataShareArticles()
      ..curPage = curPage ?? this.curPage
      ..datas = datas ?? this.datas
      ..offset = offset ?? this.offset
      ..over = over ?? this.over
      ..pageCount = pageCount ?? this.pageCount
      ..size = size ?? this.size
      ..total = total ?? this.total;
  }
}
