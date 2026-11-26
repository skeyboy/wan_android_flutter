// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_list_data_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProjectListDataEntity _$ProjectListDataEntityFromJson(
  Map<String, dynamic> json,
) => ProjectListDataEntity()
  ..curPage = const IntConverter().fromJson(json['curPage'])
  ..datas =
      (json['datas'] as List<dynamic>?)
          ?.map(
            (e) =>
                ProjectListDataItemEntity.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      []
  ..offset = const IntConverter().fromJson(json['offset'])
  ..over = const BoolConverter().fromJson(json['over'])
  ..pageCount = const IntConverter().fromJson(json['pageCount'])
  ..size = const IntConverter().fromJson(json['size'])
  ..total = const IntConverter().fromJson(json['total']);

Map<String, dynamic> _$ProjectListDataEntityToJson(
  ProjectListDataEntity instance,
) => <String, dynamic>{
  'curPage': const IntConverter().toJson(instance.curPage),
  'datas': instance.datas,
  'offset': const IntConverter().toJson(instance.offset),
  'over': const BoolConverter().toJson(instance.over),
  'pageCount': const IntConverter().toJson(instance.pageCount),
  'size': const IntConverter().toJson(instance.size),
  'total': const IntConverter().toJson(instance.total),
};

ProjectListDataItemEntity _$ProjectListDataItemEntityFromJson(
  Map<String, dynamic> json,
) => ProjectListDataItemEntity()
  ..adminAdd = const BoolConverter().fromJson(json['adminAdd'])
  ..apkLink = json['apkLink'] as String? ?? ''
  ..audit = const IntConverter().fromJson(json['audit'])
  ..author = json['author'] as String? ?? ''
  ..canEdit = const BoolConverter().fromJson(json['canEdit'])
  ..chapterId = const IntConverter().fromJson(json['chapterId'])
  ..chapterName = json['chapterName'] as String? ?? ''
  ..collect = const BoolConverter().fromJson(json['collect'])
  ..courseId = const IntConverter().fromJson(json['courseId'])
  ..desc = json['desc'] as String? ?? ''
  ..descMd = json['descMd'] as String? ?? ''
  ..envelopePic = json['envelopePic'] as String? ?? ''
  ..fresh = const BoolConverter().fromJson(json['fresh'])
  ..host = json['host'] as String? ?? ''
  ..id = const IntConverter().fromJson(json['id'])
  ..isAdminAdd = const BoolConverter().fromJson(json['isAdminAdd'])
  ..link = json['link'] as String? ?? ''
  ..niceDate = json['niceDate'] as String? ?? ''
  ..niceShareDate = json['niceShareDate'] as String? ?? ''
  ..origin = json['origin'] as String? ?? ''
  ..prefix = json['prefix'] as String? ?? ''
  ..projectLink = json['projectLink'] as String? ?? ''
  ..publishTime = const IntConverter().fromJson(json['publishTime'])
  ..realSuperChapterId = const IntConverter().fromJson(
    json['realSuperChapterId'],
  )
  ..selfVisible = const IntConverter().fromJson(json['selfVisible'])
  ..shareDate = const IntConverter().fromJson(json['shareDate'])
  ..shareUser = json['shareUser'] as String? ?? ''
  ..superChapterId = const IntConverter().fromJson(json['superChapterId'])
  ..superChapterName = json['superChapterName'] as String? ?? ''
  ..tags =
      (json['tags'] as List<dynamic>?)
          ?.map(
            (e) => ProjectListDataDatasTags.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      []
  ..title = json['title'] as String? ?? ''
  ..type = const IntConverter().fromJson(json['type'])
  ..userId = const IntConverter().fromJson(json['userId'])
  ..visible = const IntConverter().fromJson(json['visible'])
  ..zan = const IntConverter().fromJson(json['zan']);

Map<String, dynamic> _$ProjectListDataItemEntityToJson(
  ProjectListDataItemEntity instance,
) => <String, dynamic>{
  'adminAdd': const BoolConverter().toJson(instance.adminAdd),
  'apkLink': instance.apkLink,
  'audit': const IntConverter().toJson(instance.audit),
  'author': instance.author,
  'canEdit': const BoolConverter().toJson(instance.canEdit),
  'chapterId': const IntConverter().toJson(instance.chapterId),
  'chapterName': instance.chapterName,
  'collect': const BoolConverter().toJson(instance.collect),
  'courseId': const IntConverter().toJson(instance.courseId),
  'desc': instance.desc,
  'descMd': instance.descMd,
  'envelopePic': instance.envelopePic,
  'fresh': const BoolConverter().toJson(instance.fresh),
  'host': instance.host,
  'id': const IntConverter().toJson(instance.id),
  'isAdminAdd': const BoolConverter().toJson(instance.isAdminAdd),
  'link': instance.link,
  'niceDate': instance.niceDate,
  'niceShareDate': instance.niceShareDate,
  'origin': instance.origin,
  'prefix': instance.prefix,
  'projectLink': instance.projectLink,
  'publishTime': const IntConverter().toJson(instance.publishTime),
  'realSuperChapterId': const IntConverter().toJson(
    instance.realSuperChapterId,
  ),
  'selfVisible': const IntConverter().toJson(instance.selfVisible),
  'shareDate': const IntConverter().toJson(instance.shareDate),
  'shareUser': instance.shareUser,
  'superChapterId': const IntConverter().toJson(instance.superChapterId),
  'superChapterName': instance.superChapterName,
  'tags': instance.tags,
  'title': instance.title,
  'type': const IntConverter().toJson(instance.type),
  'userId': const IntConverter().toJson(instance.userId),
  'visible': const IntConverter().toJson(instance.visible),
  'zan': const IntConverter().toJson(instance.zan),
};

ProjectListDataDatasTags _$ProjectListDataDatasTagsFromJson(
  Map<String, dynamic> json,
) => ProjectListDataDatasTags()
  ..name = json['name'] as String? ?? ''
  ..url = json['url'] as String? ?? '';

Map<String, dynamic> _$ProjectListDataDatasTagsToJson(
  ProjectListDataDatasTags instance,
) => <String, dynamic>{'name': instance.name, 'url': instance.url};
