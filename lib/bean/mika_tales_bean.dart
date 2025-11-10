import 'package:json_annotation/json_annotation.dart';

part 'mika_tales_bean.g.dart';

@JsonSerializable()
class MikaTalesBean extends Object {
  @JsonKey(name: 'items')
  List<MikaTalesItems>? items;

  @JsonKey(name: 'totalNumber')
  int? totalNumber;

  MikaTalesBean(this.items, this.totalNumber);

  factory MikaTalesBean.fromJson(Map<String, dynamic> srcJson) =>
      _$MikaTalesBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MikaTalesBeanToJson(this);
}

@JsonSerializable()
class MikaTalesItems extends Object {
  @JsonKey(name: 'create_time')
  String? createTime;

  @JsonKey(name: 'finish_codes')
  List<String>? finishCodes;

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'imgs')
  List<String>? imgs;

  @JsonKey(name: 'sort')
  int? sort;

  @JsonKey(name: 'required')
  bool? required;

  @JsonKey(name: 'no_auto_show')
  bool? noAutoShow;

  MikaTalesItems(this.createTime, this.finishCodes, this.id, this.name,
      this.imgs, this.sort, this.required, this.noAutoShow);

  factory MikaTalesItems.fromJson(Map<String, dynamic> srcJson) =>
      _$MikaTalesItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MikaTalesItemsToJson(this);
}
