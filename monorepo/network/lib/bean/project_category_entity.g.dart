// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_category_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProjectCategoryEntity _$ProjectCategoryEntityFromJson(
  Map<String, dynamic> json,
) => ProjectCategoryEntity()
  ..articleList = json['articleList'] as List<dynamic>? ?? []
  ..author = json['author'] as String? ?? ''
  ..children = json['children'] as List<dynamic>? ?? []
  ..courseId = const IntConverter().fromJson(json['courseId'])
  ..cover = json['cover'] as String? ?? ''
  ..desc = json['desc'] as String? ?? ''
  ..id = const IntConverter().fromJson(json['id'])
  ..lisense = json['lisense'] as String? ?? ''
  ..lisenseLink = json['lisenseLink'] as String? ?? ''
  ..name = json['name'] as String? ?? ''
  ..order = const IntConverter().fromJson(json['order'])
  ..parentChapterId = const IntConverter().fromJson(json['parentChapterId'])
  ..type = const IntConverter().fromJson(json['type'])
  ..userControlSetTop = const BoolConverter().fromJson(
    json['userControlSetTop'],
  )
  ..visible = const IntConverter().fromJson(json['visible']);

Map<String, dynamic> _$ProjectCategoryEntityToJson(
  ProjectCategoryEntity instance,
) => <String, dynamic>{
  'articleList': instance.articleList,
  'author': instance.author,
  'children': instance.children,
  'courseId': const IntConverter().toJson(instance.courseId),
  'cover': instance.cover,
  'desc': instance.desc,
  'id': const IntConverter().toJson(instance.id),
  'lisense': instance.lisense,
  'lisenseLink': instance.lisenseLink,
  'name': instance.name,
  'order': const IntConverter().toJson(instance.order),
  'parentChapterId': const IntConverter().toJson(instance.parentChapterId),
  'type': const IntConverter().toJson(instance.type),
  'userControlSetTop': const BoolConverter().toJson(instance.userControlSetTop),
  'visible': const IntConverter().toJson(instance.visible),
};
