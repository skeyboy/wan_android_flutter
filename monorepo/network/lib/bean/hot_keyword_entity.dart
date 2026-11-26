import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:network/bean/json_converters.dart';

part 'hot_keyword_entity.g.dart';

@JsonSerializable()
class HotKeywordEntity {
  @IntConverter()
  int id = 0;
  @JsonKey(defaultValue: '')
  String link = '';
  @JsonKey(defaultValue: '')
  String name = '';
  @IntConverter()
  int order = 0;
  @IntConverter()
  int visible = 0;

  HotKeywordEntity();

  factory HotKeywordEntity.fromJson(Map<String, dynamic> json) =>
      _$HotKeywordEntityFromJson(json);

  Map<String, dynamic> toJson() => _$HotKeywordEntityToJson(this);

  @override
  String toString() => jsonEncode(this);
}

extension HotKeywordEntityExtension on HotKeywordEntity {
  HotKeywordEntity copyWith({
    int? id,
    String? link,
    String? name,
    int? order,
    int? visible,
  }) {
    return HotKeywordEntity()
      ..id = id ?? this.id
      ..link = link ?? this.link
      ..name = name ?? this.name
      ..order = order ?? this.order
      ..visible = visible ?? this.visible;
  }
}
