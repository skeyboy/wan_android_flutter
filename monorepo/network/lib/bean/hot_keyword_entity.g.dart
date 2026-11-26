// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hot_keyword_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HotKeywordEntity _$HotKeywordEntityFromJson(Map<String, dynamic> json) =>
    HotKeywordEntity()
      ..id = const IntConverter().fromJson(json['id'])
      ..link = json['link'] as String? ?? ''
      ..name = json['name'] as String? ?? ''
      ..order = const IntConverter().fromJson(json['order'])
      ..visible = const IntConverter().fromJson(json['visible']);

Map<String, dynamic> _$HotKeywordEntityToJson(HotKeywordEntity instance) =>
    <String, dynamic>{
      'id': const IntConverter().toJson(instance.id),
      'link': instance.link,
      'name': instance.name,
      'order': const IntConverter().toJson(instance.order),
      'visible': const IntConverter().toJson(instance.visible),
    };
