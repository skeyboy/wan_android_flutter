import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:network/bean/json_converters.dart';

part 'article_data_entity.g.dart';

@JsonSerializable()
class ArticleDataEntity {
  @IntConverter()
  int curPage = 0;
  @JsonKey(defaultValue: <ArticleItemEntity>[])
  List<ArticleItemEntity> datas = <ArticleItemEntity>[];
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

  ArticleDataEntity();

  factory ArticleDataEntity.fromJson(Map<String, dynamic> json) =>
      _$ArticleDataEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ArticleDataEntityToJson(this);

  @override
  String toString() => jsonEncode(this);
}

@JsonSerializable()
class ArticleItemEntity with ChangeNotifier {
  @BoolConverter()
  bool adminAdd = false;
  @JsonKey(defaultValue: '')
  String apkLink = '';
  @IntConverter()
  int audit = 0;
  String? author;
  @BoolConverter()
  bool canEdit = false;
  @IntConverter()
  int chapterId = 0;
  String? chapterName;
  @JsonKey(name: 'collect')
  @BoolConverter()
  bool? collectValue;

  set collect(bool value) {
    collectValue = value;
    notifyListeners();
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get collect => collectValue ?? false;

  @IntConverter()
  int courseId = 0;
  @JsonKey(defaultValue: '')
  String desc = '';
  @JsonKey(defaultValue: '')
  String descMd = '';
  @JsonKey(defaultValue: '')
  String envelopePic = '';
  @BoolConverter()
  bool fresh = false;
  @JsonKey(defaultValue: '')
  String host = '';
  @IntConverter()
  int id = 0;
  @BoolConverter()
  bool isAdminAdd = false;
  @JsonKey(defaultValue: '')
  String link = '';
  @JsonKey(defaultValue: '')
  String niceDate = '';
  @JsonKey(defaultValue: '')
  String niceShareDate = '';
  @JsonKey(defaultValue: '')
  String origin = '';
  @JsonKey(defaultValue: '')
  String prefix = '';
  @JsonKey(defaultValue: '')
  String projectLink = '';
  @IntConverter()
  int publishTime = 0;
  @IntConverter()
  int realSuperChapterId = 0;
  @IntConverter()
  int selfVisible = 0;
  @IntConverter()
  int shareDate = 0;
  String? shareUser;
  @IntConverter()
  int superChapterId = 0;
  String? superChapterName;
  @JsonKey(defaultValue: <dynamic>[])
  List<dynamic> tags = <dynamic>[];
  @JsonKey(defaultValue: '')
  String title = '';
  @NullableIntConverter()
  int? type;
  @IntConverter()
  int userId = 0;
  @IntConverter()
  int visible = 0;
  @IntConverter()
  int zan = 0;

  ArticleItemEntity();

  factory ArticleItemEntity.fromJson(Map<String, dynamic> json) =>
      _$ArticleItemEntityFromJson(json);

  Map<String, dynamic> toJson() {
    final json = _$ArticleItemEntityToJson(this);
    json['collect'] = collect;
    return json;
  }

  @override
  String toString() => jsonEncode(this);
}

extension ArticleDataEntityExtension on ArticleDataEntity {
  ArticleDataEntity copyWith({
    int? curPage,
    List<ArticleItemEntity>? datas,
    int? offset,
    bool? over,
    int? pageCount,
    int? size,
    int? total,
  }) {
    return ArticleDataEntity()
      ..curPage = curPage ?? this.curPage
      ..datas = datas ?? this.datas
      ..offset = offset ?? this.offset
      ..over = over ?? this.over
      ..pageCount = pageCount ?? this.pageCount
      ..size = size ?? this.size
      ..total = total ?? this.total;
  }
}

extension ArticleItemEntityExtension on ArticleItemEntity {
  ArticleItemEntity copyWith({
    bool? adminAdd,
    String? apkLink,
    int? audit,
    String? author,
    bool? canEdit,
    int? chapterId,
    String? chapterName,
    bool? collect,
    int? courseId,
    String? desc,
    String? descMd,
    String? envelopePic,
    bool? fresh,
    String? host,
    int? id,
    bool? isAdminAdd,
    String? link,
    String? niceDate,
    String? niceShareDate,
    String? origin,
    String? prefix,
    String? projectLink,
    int? publishTime,
    int? realSuperChapterId,
    int? selfVisible,
    int? shareDate,
    String? shareUser,
    int? superChapterId,
    String? superChapterName,
    List<dynamic>? tags,
    String? title,
    int? type,
    int? userId,
    int? visible,
    int? zan,
  }) {
    return ArticleItemEntity()
      ..adminAdd = adminAdd ?? this.adminAdd
      ..apkLink = apkLink ?? this.apkLink
      ..audit = audit ?? this.audit
      ..author = author ?? this.author
      ..canEdit = canEdit ?? this.canEdit
      ..chapterId = chapterId ?? this.chapterId
      ..chapterName = chapterName ?? this.chapterName
      ..collect = collect ?? this.collect
      ..courseId = courseId ?? this.courseId
      ..desc = desc ?? this.desc
      ..descMd = descMd ?? this.descMd
      ..envelopePic = envelopePic ?? this.envelopePic
      ..fresh = fresh ?? this.fresh
      ..host = host ?? this.host
      ..id = id ?? this.id
      ..isAdminAdd = isAdminAdd ?? this.isAdminAdd
      ..link = link ?? this.link
      ..niceDate = niceDate ?? this.niceDate
      ..niceShareDate = niceShareDate ?? this.niceShareDate
      ..origin = origin ?? this.origin
      ..prefix = prefix ?? this.prefix
      ..projectLink = projectLink ?? this.projectLink
      ..publishTime = publishTime ?? this.publishTime
      ..realSuperChapterId = realSuperChapterId ?? this.realSuperChapterId
      ..selfVisible = selfVisible ?? this.selfVisible
      ..shareDate = shareDate ?? this.shareDate
      ..shareUser = shareUser ?? this.shareUser
      ..superChapterId = superChapterId ?? this.superChapterId
      ..superChapterName = superChapterName ?? this.superChapterName
      ..tags = tags ?? this.tags
      ..title = title ?? this.title
      ..type = type ?? this.type
      ..userId = userId ?? this.userId
      ..visible = visible ?? this.visible
      ..zan = zan ?? this.zan;
  }
}
