import 'package:json_annotation/json_annotation.dart';

part 'mi_circle_list_data.g.dart';

@JsonSerializable()
class MiCircleListData extends Object {
  @JsonKey(name: 'items')
  List<CircleItems> items;

  MiCircleListData(
    this.items,
  );

  factory MiCircleListData.fromJson(Map<String, dynamic> srcJson) =>
      _$MiCircleListDataFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MiCircleListDataToJson(this);
}

@JsonSerializable()
class CircleItems extends Object {
  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'level')
  int? level;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'url')
  String? url;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'has_finished')
  bool? hasFinished;

  @JsonKey(name: 'items')
  List<Items>? items;

  CircleItems(
    this.id,
    this.level,
    this.img,
    this.name,
    this.hasFinished,
    this.items,
  );

  factory CircleItems.fromJson(Map<String, dynamic> srcJson) =>
      _$CircleItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CircleItemsToJson(this);
}

@JsonSerializable()
class Items extends Object {
  @JsonKey(name: 'role')
  String? role;

  @JsonKey(name: 'content')
  String? content;

  @JsonKey(name: 'img')
  String? img;

  @JsonKey(name: 'children')
  List<Items>? children;

  @JsonKey(name: 'emotion_title')
  String? motionTitle;

  @JsonKey(name: 'emotion_text')
  String? motionContent;

  @JsonKey(name: 'isOpenEmotion')
  bool? isOpenEmotion;

  Items(this.role, this.content,
      {this.img,
      this.children,
      this.motionTitle,
      this.motionContent,
      this.isOpenEmotion});

  factory Items.fromJson(Map<String, dynamic> srcJson) =>
      _$ItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ItemsToJson(this);
}

@JsonSerializable()
class SelectCache extends Object {
  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'index')
  List<Items>? selectList;

  SelectCache(this.id, this.selectList);

  factory SelectCache.fromJson(Map<String, dynamic> srcJson) =>
      _$SelectCacheFromJson(srcJson);

  Map<String, dynamic> toJson() => _$SelectCacheToJson(this);
}
