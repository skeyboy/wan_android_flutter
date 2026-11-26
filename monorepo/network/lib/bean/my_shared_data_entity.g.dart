// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_shared_data_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MySharedDataEntity _$MySharedDataEntityFromJson(Map<String, dynamic> json) =>
    MySharedDataEntity()
      ..coinInfo = json['coinInfo'] == null
          ? MySharedDataCoinInfo()
          : MySharedDataCoinInfo.fromJson(
              json['coinInfo'] as Map<String, dynamic>,
            )
      ..shareArticles = json['shareArticles'] == null
          ? MySharedDataShareArticles()
          : MySharedDataShareArticles.fromJson(
              json['shareArticles'] as Map<String, dynamic>,
            );

Map<String, dynamic> _$MySharedDataEntityToJson(MySharedDataEntity instance) =>
    <String, dynamic>{
      'coinInfo': instance.coinInfo,
      'shareArticles': instance.shareArticles,
    };

MySharedDataCoinInfo _$MySharedDataCoinInfoFromJson(
  Map<String, dynamic> json,
) => MySharedDataCoinInfo()
  ..coinCount = const IntConverter().fromJson(json['coinCount'])
  ..level = const IntConverter().fromJson(json['level'])
  ..nickname = json['nickname'] as String? ?? ''
  ..rank = json['rank'] as String? ?? ''
  ..userId = const IntConverter().fromJson(json['userId'])
  ..username = json['username'] as String? ?? '';

Map<String, dynamic> _$MySharedDataCoinInfoToJson(
  MySharedDataCoinInfo instance,
) => <String, dynamic>{
  'coinCount': const IntConverter().toJson(instance.coinCount),
  'level': const IntConverter().toJson(instance.level),
  'nickname': instance.nickname,
  'rank': instance.rank,
  'userId': const IntConverter().toJson(instance.userId),
  'username': instance.username,
};

MySharedDataShareArticles _$MySharedDataShareArticlesFromJson(
  Map<String, dynamic> json,
) => MySharedDataShareArticles()
  ..curPage = const IntConverter().fromJson(json['curPage'])
  ..datas =
      (json['datas'] as List<dynamic>?)
          ?.map((e) => ArticleItemEntity.fromJson(e as Map<String, dynamic>))
          .toList() ??
      []
  ..offset = const IntConverter().fromJson(json['offset'])
  ..over = const BoolConverter().fromJson(json['over'])
  ..pageCount = const IntConverter().fromJson(json['pageCount'])
  ..size = const IntConverter().fromJson(json['size'])
  ..total = const IntConverter().fromJson(json['total']);

Map<String, dynamic> _$MySharedDataShareArticlesToJson(
  MySharedDataShareArticles instance,
) => <String, dynamic>{
  'curPage': const IntConverter().toJson(instance.curPage),
  'datas': instance.datas,
  'offset': const IntConverter().toJson(instance.offset),
  'over': const BoolConverter().toJson(instance.over),
  'pageCount': const IntConverter().toJson(instance.pageCount),
  'size': const IntConverter().toJson(instance.size),
  'total': const IntConverter().toJson(instance.total),
};
