import 'package:json_annotation/json_annotation.dart';

part 'fish_store.g.dart';

@JsonSerializable()
class FishStore extends Object {
  @JsonKey(name: 'user_mikas')
  List<User_mikas>? userMikas;

  @JsonKey(name: 'items')
  List<Items>? items;

  FishStore(
    this.userMikas,
    this.items,
  );

  factory FishStore.fromJson(Map<String, dynamic> srcJson) =>
      _$FishStoreFromJson(srcJson);

  Map<String, dynamic> toJson() => _$FishStoreToJson(this);
}

@JsonSerializable()
class User_mikas extends Object {
  @JsonKey(name: 'user_code')
  String userCode;

  @JsonKey(name: 'make_fish')
  int makeFish;

  @JsonKey(name: 'spend_fish')
  int spendFish;

  @JsonKey(name: 'yoke')
  int yoke;

  User_mikas(
    this.userCode,
    this.makeFish,
    this.spendFish,
    this.yoke,
  );

  factory User_mikas.fromJson(Map<String, dynamic> srcJson) =>
      _$User_mikasFromJson(srcJson);

  Map<String, dynamic> toJson() => _$User_mikasToJson(this);
}

@JsonSerializable()
class Items extends Object {
  @JsonKey(name: 'create_time')
  String createTime;

  @JsonKey(name: 'fish')
  int fish;

  @JsonKey(name: 'desc')
  String desc;

  @JsonKey(name: 'user_code')
  String? user_code;

  Items(this.createTime, this.fish, this.desc, this.user_code);

  factory Items.fromJson(Map<String, dynamic> srcJson) =>
      _$ItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ItemsToJson(this);
}
