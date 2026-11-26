// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banner_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BannerEntity _$BannerEntityFromJson(Map<String, dynamic> json) => BannerEntity()
  ..desc = json['desc'] as String? ?? ''
  ..id = const IntConverter().fromJson(json['id'])
  ..imagePath = json['imagePath'] as String? ?? ''
  ..isVisible = const IntConverter().fromJson(json['isVisible'])
  ..order = const IntConverter().fromJson(json['order'])
  ..title = json['title'] as String? ?? ''
  ..type = const IntConverter().fromJson(json['type'])
  ..url = json['url'] as String? ?? '';

Map<String, dynamic> _$BannerEntityToJson(BannerEntity instance) =>
    <String, dynamic>{
      'desc': instance.desc,
      'id': const IntConverter().toJson(instance.id),
      'imagePath': instance.imagePath,
      'isVisible': const IntConverter().toJson(instance.isVisible),
      'order': const IntConverter().toJson(instance.order),
      'title': instance.title,
      'type': const IntConverter().toJson(instance.type),
      'url': instance.url,
    };
