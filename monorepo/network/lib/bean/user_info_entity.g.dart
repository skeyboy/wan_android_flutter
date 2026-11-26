// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_info_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserInfoEntity _$UserInfoEntityFromJson(Map<String, dynamic> json) =>
    UserInfoEntity()
      ..admin = const BoolConverter().fromJson(json['admin'])
      ..chapterTops = json['chapterTops'] as List<dynamic>? ?? []
      ..coinCount = const IntConverter().fromJson(json['coinCount'])
      ..collectIds = const IntListConverter().fromJson(json['collectIds'])
      ..email = json['email'] as String? ?? ''
      ..icon = json['icon'] as String? ?? ''
      ..id = const IntConverter().fromJson(json['id'])
      ..nickname = json['nickname'] as String? ?? ''
      ..password = json['password'] as String? ?? ''
      ..publicName = json['publicName'] as String? ?? ''
      ..token = json['token'] as String? ?? ''
      ..type = const IntConverter().fromJson(json['type'])
      ..username = json['username'] as String? ?? '';

Map<String, dynamic> _$UserInfoEntityToJson(UserInfoEntity instance) =>
    <String, dynamic>{
      'admin': const BoolConverter().toJson(instance.admin),
      'chapterTops': instance.chapterTops,
      'coinCount': const IntConverter().toJson(instance.coinCount),
      'collectIds': const IntListConverter().toJson(instance.collectIds),
      'email': instance.email,
      'icon': instance.icon,
      'id': const IntConverter().toJson(instance.id),
      'nickname': instance.nickname,
      'password': instance.password,
      'publicName': instance.publicName,
      'token': instance.token,
      'type': const IntConverter().toJson(instance.type),
      'username': instance.username,
    };
