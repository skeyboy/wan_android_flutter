import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:network/bean/json_converters.dart';

part 'user_tool_entity.g.dart';

@JsonSerializable()
class UserToolEntity {
  @JsonKey(defaultValue: '')
  String desc = '';
  @JsonKey(defaultValue: '')
  String icon = '';
  @IntConverter()
  int id = 0;
  @JsonKey(defaultValue: '')
  String link = '';
  @JsonKey(defaultValue: '')
  String name = '';
  @IntConverter()
  int order = 0;
  @IntConverter()
  int userId = 0;
  @IntConverter()
  int visible = 0;

  UserToolEntity();

  factory UserToolEntity.fromJson(Map<String, dynamic> json) =>
      _$UserToolEntityFromJson(json);

  Map<String, dynamic> toJson() => _$UserToolEntityToJson(this);

  @override
  String toString() => jsonEncode(this);
}

extension UserToolEntityExtension on UserToolEntity {
  UserToolEntity copyWith({
    String? desc,
    String? icon,
    int? id,
    String? link,
    String? name,
    int? order,
    int? userId,
    int? visible,
  }) {
    return UserToolEntity()
      ..desc = desc ?? this.desc
      ..icon = icon ?? this.icon
      ..id = id ?? this.id
      ..link = link ?? this.link
      ..name = name ?? this.name
      ..order = order ?? this.order
      ..userId = userId ?? this.userId
      ..visible = visible ?? this.visible;
  }
}
