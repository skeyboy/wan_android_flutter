import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:network/bean/json_converters.dart';

part 'banner_entity.g.dart';

@JsonSerializable()
class BannerEntity {
  @JsonKey(defaultValue: '')
  String desc = '';
  @IntConverter()
  int id = 0;
  @JsonKey(defaultValue: '')
  String imagePath = '';
  @IntConverter()
  int isVisible = 0;
  @IntConverter()
  int order = 0;
  @JsonKey(defaultValue: '')
  String title = '';
  @IntConverter()
  int type = 0;
  @JsonKey(defaultValue: '')
  String url = '';

  BannerEntity();

  factory BannerEntity.fromJson(Map<String, dynamic> json) =>
      _$BannerEntityFromJson(json);

  Map<String, dynamic> toJson() => _$BannerEntityToJson(this);

  @override
  String toString() => jsonEncode(this);
}

extension BannerEntityExtension on BannerEntity {
  BannerEntity copyWith({
    String? desc,
    int? id,
    String? imagePath,
    int? isVisible,
    int? order,
    String? title,
    int? type,
    String? url,
  }) {
    return BannerEntity()
      ..desc = desc ?? this.desc
      ..id = id ?? this.id
      ..imagePath = imagePath ?? this.imagePath
      ..isVisible = isVisible ?? this.isVisible
      ..order = order ?? this.order
      ..title = title ?? this.title
      ..type = type ?? this.type
      ..url = url ?? this.url;
  }
}
