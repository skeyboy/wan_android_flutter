import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:network/bean/json_converters.dart';

part 'project_list_data_entity.g.dart';

@JsonSerializable()
class ProjectListDataEntity {
  @IntConverter()
  int curPage = 0;
  @JsonKey(defaultValue: <ProjectListDataItemEntity>[])
  List<ProjectListDataItemEntity> datas = <ProjectListDataItemEntity>[];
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

  ProjectListDataEntity();

  factory ProjectListDataEntity.fromJson(Map<String, dynamic> json) =>
      _$ProjectListDataEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectListDataEntityToJson(this);

  @override
  String toString() => jsonEncode(this);
}

@JsonSerializable()
class ProjectListDataItemEntity {
  @BoolConverter()
  bool adminAdd = false;
  @JsonKey(defaultValue: '')
  String apkLink = '';
  @IntConverter()
  int audit = 0;
  @JsonKey(defaultValue: '')
  String author = '';
  @BoolConverter()
  bool canEdit = false;
  @IntConverter()
  int chapterId = 0;
  @JsonKey(defaultValue: '')
  String chapterName = '';
  @BoolConverter()
  bool collect = false;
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
  @JsonKey(defaultValue: '')
  String shareUser = '';
  @IntConverter()
  int superChapterId = 0;
  @JsonKey(defaultValue: '')
  String superChapterName = '';
  @JsonKey(defaultValue: <ProjectListDataDatasTags>[])
  List<ProjectListDataDatasTags> tags = <ProjectListDataDatasTags>[];
  @JsonKey(defaultValue: '')
  String title = '';
  @IntConverter()
  int type = 0;
  @IntConverter()
  int userId = 0;
  @IntConverter()
  int visible = 0;
  @IntConverter()
  int zan = 0;

  ProjectListDataItemEntity();

  factory ProjectListDataItemEntity.fromJson(Map<String, dynamic> json) =>
      _$ProjectListDataItemEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectListDataItemEntityToJson(this);

  @override
  String toString() => jsonEncode(this);
}

@JsonSerializable()
class ProjectListDataDatasTags {
  @JsonKey(defaultValue: '')
  String name = '';
  @JsonKey(defaultValue: '')
  String url = '';

  ProjectListDataDatasTags();

  factory ProjectListDataDatasTags.fromJson(Map<String, dynamic> json) =>
      _$ProjectListDataDatasTagsFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectListDataDatasTagsToJson(this);

  @override
  String toString() => jsonEncode(this);
}

extension ProjectListDataEntityExtension on ProjectListDataEntity {
  ProjectListDataEntity copyWith({
    int? curPage,
    List<ProjectListDataItemEntity>? datas,
    int? offset,
    bool? over,
    int? pageCount,
    int? size,
    int? total,
  }) {
    return ProjectListDataEntity()
      ..curPage = curPage ?? this.curPage
      ..datas = datas ?? this.datas
      ..offset = offset ?? this.offset
      ..over = over ?? this.over
      ..pageCount = pageCount ?? this.pageCount
      ..size = size ?? this.size
      ..total = total ?? this.total;
  }
}

extension ProjectListDataDatasExtension on ProjectListDataItemEntity {
  ProjectListDataItemEntity copyWith({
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
    List<ProjectListDataDatasTags>? tags,
    String? title,
    int? type,
    int? userId,
    int? visible,
    int? zan,
  }) {
    return ProjectListDataItemEntity()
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

extension ProjectListDataDatasTagsExtension on ProjectListDataDatasTags {
  ProjectListDataDatasTags copyWith({String? name, String? url}) {
    return ProjectListDataDatasTags()
      ..name = name ?? this.name
      ..url = url ?? this.url;
  }
}
