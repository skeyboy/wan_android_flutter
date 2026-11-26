// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_todo_data_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyTodoDataEntity _$MyTodoDataEntityFromJson(Map<String, dynamic> json) =>
    MyTodoDataEntity()
      ..curPage = const IntConverter().fromJson(json['curPage'])
      ..datas =
          (json['datas'] as List<dynamic>?)
              ?.map((e) => MyTodoDataItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          []
      ..offset = const IntConverter().fromJson(json['offset'])
      ..over = const BoolConverter().fromJson(json['over'])
      ..pageCount = const IntConverter().fromJson(json['pageCount'])
      ..size = const IntConverter().fromJson(json['size'])
      ..total = const IntConverter().fromJson(json['total']);

Map<String, dynamic> _$MyTodoDataEntityToJson(MyTodoDataEntity instance) =>
    <String, dynamic>{
      'curPage': const IntConverter().toJson(instance.curPage),
      'datas': instance.datas,
      'offset': const IntConverter().toJson(instance.offset),
      'over': const BoolConverter().toJson(instance.over),
      'pageCount': const IntConverter().toJson(instance.pageCount),
      'size': const IntConverter().toJson(instance.size),
      'total': const IntConverter().toJson(instance.total),
    };

MyTodoDataItem _$MyTodoDataItemFromJson(Map<String, dynamic> json) =>
    MyTodoDataItem()
      ..completeDate = const IntConverter().fromJson(json['completeDate'])
      ..completeDateStr = json['completeDateStr'] as String? ?? ''
      ..content = json['content'] as String? ?? ''
      ..date = const IntConverter().fromJson(json['date'])
      ..dateStr = json['dateStr'] as String? ?? ''
      ..id = const IntConverter().fromJson(json['id'])
      ..priority = const IntConverter().fromJson(json['priority'])
      ..status = const IntConverter().fromJson(json['status'])
      ..title = json['title'] as String? ?? ''
      ..type = const IntConverter().fromJson(json['type'])
      ..userId = const IntConverter().fromJson(json['userId']);

Map<String, dynamic> _$MyTodoDataItemToJson(MyTodoDataItem instance) =>
    <String, dynamic>{
      'completeDate': const IntConverter().toJson(instance.completeDate),
      'completeDateStr': instance.completeDateStr,
      'content': instance.content,
      'date': const IntConverter().toJson(instance.date),
      'dateStr': instance.dateStr,
      'id': const IntConverter().toJson(instance.id),
      'priority': const IntConverter().toJson(instance.priority),
      'status': const IntConverter().toJson(instance.status),
      'title': instance.title,
      'type': const IntConverter().toJson(instance.type),
      'userId': const IntConverter().toJson(instance.userId),
    };
