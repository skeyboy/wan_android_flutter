import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:network/bean/json_converters.dart';

part 'user_info_entity.g.dart';

@JsonSerializable()
class UserInfoEntity {
  @BoolConverter()
  bool admin = false;
  @JsonKey(defaultValue: <dynamic>[])
  List<dynamic> chapterTops = <dynamic>[];
  @IntConverter()
  int coinCount = 0;
  @IntListConverter()
  List<int> collectIds = <int>[];
  @JsonKey(defaultValue: '')
  String email = '';
  @JsonKey(defaultValue: '')
  String icon = '';
  @IntConverter()
  int id = 0;
  @JsonKey(defaultValue: '')
  String nickname = '';
  @JsonKey(defaultValue: '')
  String password = '';
  @JsonKey(defaultValue: '')
  String publicName = '';
  @JsonKey(defaultValue: '')
  String token = '';
  @IntConverter()
  int type = 0;
  @JsonKey(defaultValue: '')
  String username = '';

  UserInfoEntity();

  factory UserInfoEntity.fromJson(Map<String, dynamic> json) =>
      _$UserInfoEntityFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoEntityToJson(this);

  @override
  String toString() => jsonEncode(this);
}

extension UserInfoEntityExtension on UserInfoEntity {
  UserInfoEntity copyWith({
    bool? admin,
    List<dynamic>? chapterTops,
    int? coinCount,
    List<int>? collectIds,
    String? email,
    String? icon,
    int? id,
    String? nickname,
    String? password,
    String? publicName,
    String? token,
    int? type,
    String? username,
  }) {
    return UserInfoEntity()
      ..admin = admin ?? this.admin
      ..chapterTops = chapterTops ?? this.chapterTops
      ..coinCount = coinCount ?? this.coinCount
      ..collectIds = collectIds ?? this.collectIds
      ..email = email ?? this.email
      ..icon = icon ?? this.icon
      ..id = id ?? this.id
      ..nickname = nickname ?? this.nickname
      ..password = password ?? this.password
      ..publicName = publicName ?? this.publicName
      ..token = token ?? this.token
      ..type = type ?? this.type
      ..username = username ?? this.username;
  }
}
