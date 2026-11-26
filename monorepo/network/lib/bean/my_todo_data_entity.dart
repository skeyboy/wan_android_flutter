import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:network/bean/json_converters.dart';

part 'my_todo_data_entity.g.dart';

@JsonSerializable()
class MyTodoDataEntity {
  @IntConverter()
  int curPage = 0;
  @JsonKey(defaultValue: <MyTodoDataItem>[])
  List<MyTodoDataItem> datas = <MyTodoDataItem>[];
  @IntConverter()
  int offset = 0;
  @BoolConverter()
  bool over = false;
  @IntConverter()
  int pageCount = 0;
  @IntConverter()
  int size = 0;
  @IntConverter()
  int total = 0;

  MyTodoDataEntity();

  factory MyTodoDataEntity.fromJson(Map<String, dynamic> json) =>
      _$MyTodoDataEntityFromJson(json);

  Map<String, dynamic> toJson() => _$MyTodoDataEntityToJson(this);

  @override
  String toString() => jsonEncode(this);
}

@JsonSerializable()
class MyTodoDataItem {
  @IntConverter()
  int completeDate = 0;
  @JsonKey(defaultValue: '')
  String completeDateStr = '';
  @JsonKey(defaultValue: '')
  String content = '';
  @IntConverter()
  int date = 0;
  @JsonKey(defaultValue: '')
  String dateStr = '';
  @IntConverter()
  int id = 0;
  @IntConverter()
  int priority = 0;
  @IntConverter()
  int status = 0;
  @JsonKey(defaultValue: '')
  String title = '';
  @IntConverter()
  int type = 0;
  @IntConverter()
  int userId = 0;

  MyTodoDataItem();

  factory MyTodoDataItem.fromJson(Map<String, dynamic> json) =>
      _$MyTodoDataItemFromJson(json);

  Map<String, dynamic> toJson() => _$MyTodoDataItemToJson(this);

  @override
  String toString() => jsonEncode(this);
}

extension MyTodoDataEntityExtension on MyTodoDataEntity {
  MyTodoDataEntity copyWith({
    int? curPage,
    List<MyTodoDataItem>? datas,
    int? offset,
    bool? over,
    int? pageCount,
    int? size,
    int? total,
  }) {
    return MyTodoDataEntity()
      ..curPage = curPage ?? this.curPage
      ..datas = datas ?? this.datas
      ..offset = offset ?? this.offset
      ..over = over ?? this.over
      ..pageCount = pageCount ?? this.pageCount
      ..size = size ?? this.size
      ..total = total ?? this.total;
  }
}

extension MyTodoDataDatasExtension on MyTodoDataItem {
  MyTodoDataItem copyWith({
    int? completeDate,
    String? completeDateStr,
    String? content,
    int? date,
    String? dateStr,
    int? id,
    int? priority,
    int? status,
    String? title,
    int? type,
    int? userId,
  }) {
    return MyTodoDataItem()
      ..completeDate = completeDate ?? this.completeDate
      ..completeDateStr = completeDateStr ?? this.completeDateStr
      ..content = content ?? this.content
      ..date = date ?? this.date
      ..dateStr = dateStr ?? this.dateStr
      ..id = id ?? this.id
      ..priority = priority ?? this.priority
      ..status = status ?? this.status
      ..title = title ?? this.title
      ..type = type ?? this.type
      ..userId = userId ?? this.userId;
  }
}
