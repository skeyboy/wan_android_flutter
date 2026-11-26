// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_tool_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserToolEntity _$UserToolEntityFromJson(Map<String, dynamic> json) =>
    UserToolEntity()
      ..desc = json['desc'] as String? ?? ''
      ..icon = json['icon'] as String? ?? ''
      ..id = const IntConverter().fromJson(json['id'])
      ..link = json['link'] as String? ?? ''
      ..name = json['name'] as String? ?? ''
      ..order = const IntConverter().fromJson(json['order'])
      ..userId = const IntConverter().fromJson(json['userId'])
      ..visible = const IntConverter().fromJson(json['visible']);

Map<String, dynamic> _$UserToolEntityToJson(UserToolEntity instance) =>
    <String, dynamic>{
      'desc': instance.desc,
      'icon': instance.icon,
      'id': const IntConverter().toJson(instance.id),
      'link': instance.link,
      'name': instance.name,
      'order': const IntConverter().toJson(instance.order),
      'userId': const IntConverter().toJson(instance.userId),
      'visible': const IntConverter().toJson(instance.visible),
    };
