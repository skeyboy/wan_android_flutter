import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:network/bean/json_converters.dart';

part 'project_category_entity.g.dart';

@JsonSerializable()
class ProjectCategoryEntity {
  @JsonKey(defaultValue: <dynamic>[])
  List<dynamic> articleList = <dynamic>[];
  @JsonKey(defaultValue: '')
  String author = '';
  @JsonKey(defaultValue: <dynamic>[])
  List<dynamic> children = <dynamic>[];
  @IntConverter()
  int courseId = 0;
  @JsonKey(defaultValue: '')
  String cover = '';
  @JsonKey(defaultValue: '')
  String desc = '';
  @IntConverter()
  int id = 0;
  @JsonKey(defaultValue: '')
  String lisense = '';
  @JsonKey(defaultValue: '')
  String lisenseLink = '';
  @JsonKey(defaultValue: '')
  String name = '';
  @IntConverter()
  int order = 0;
  @IntConverter()
  int parentChapterId = 0;
  @IntConverter()
  int type = 0;
  @BoolConverter()
  bool userControlSetTop = false;
  @IntConverter()
  int visible = 0;

  ProjectCategoryEntity();

  factory ProjectCategoryEntity.fromJson(Map<String, dynamic> json) =>
      _$ProjectCategoryEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectCategoryEntityToJson(this);

  @override
  String toString() => jsonEncode(this);
}

extension ProjectCategoryEntityExtension on ProjectCategoryEntity {
  ProjectCategoryEntity copyWith({
    List<dynamic>? articleList,
    String? author,
    List<dynamic>? children,
    int? courseId,
    String? cover,
    String? desc,
    int? id,
    String? lisense,
    String? lisenseLink,
    String? name,
    int? order,
    int? parentChapterId,
    int? type,
    bool? userControlSetTop,
    int? visible,
  }) {
    return ProjectCategoryEntity()
      ..articleList = articleList ?? this.articleList
      ..author = author ?? this.author
      ..children = children ?? this.children
      ..courseId = courseId ?? this.courseId
      ..cover = cover ?? this.cover
      ..desc = desc ?? this.desc
      ..id = id ?? this.id
      ..lisense = lisense ?? this.lisense
      ..lisenseLink = lisenseLink ?? this.lisenseLink
      ..name = name ?? this.name
      ..order = order ?? this.order
      ..parentChapterId = parentChapterId ?? this.parentChapterId
      ..type = type ?? this.type
      ..userControlSetTop = userControlSetTop ?? this.userControlSetTop
      ..visible = visible ?? this.visible;
  }
}
