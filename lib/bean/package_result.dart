import 'package:json_annotation/json_annotation.dart';

part 'package_result.g.dart';

@JsonSerializable()
class PackageResult extends Object {
  @JsonKey(name: 'items')
  List<PackageItem>? items;

  PackageResult(
    this.items,
  );

  factory PackageResult.fromJson(Map<String, dynamic> srcJson) =>
      _$PackageResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PackageResultToJson(this);
}

@JsonSerializable()
class PackageItem extends Object {
  @JsonKey(name: 'name')
  String name;

  @JsonKey(name: 'intro')
  String intro;

  @JsonKey(name: 'img')
  String img;

  @JsonKey(name: 'count')
  int count = 0;

  @JsonKey(name: 'type')
  String? type;

  PackageItem(this.name, this.intro, this.img, {this.count = 0, this.type});

  factory PackageItem.fromJson(Map<String, dynamic> srcJson) =>
      _$PackageItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PackageItemToJson(this);
}
