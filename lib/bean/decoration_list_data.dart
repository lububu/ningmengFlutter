import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/main.dart';
import 'package:mika/view/main/room.dart';

part 'decoration_list_data.g.dart';

@JsonSerializable()
class DecorationListData extends Object {
  @JsonKey(name: 'items')
  List<DecorationListItems>? items;

  DecorationListData(
    this.items,
  );

  factory DecorationListData.fromJson(Map<String, dynamic> srcJson) =>
      _$DecorationListDataFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DecorationListDataToJson(this);
}

@JsonSerializable()
class DecorationListItems extends Object {
  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'decorations')
  String? decorations;

  //"month"  "stone" "fish" "free"
  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'count')
  int? count;

  @JsonKey(name: 'isUnlock')
  bool? isUnlock;

  Room? room;

  DecorationListItems(
    this.id,
    this.name,
    this.decorations,
    this.type,
    this.count,
    this.isUnlock,
  );

  factory DecorationListItems.fromJson(Map<String, dynamic> srcJson) =>
      _$DecorationListItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DecorationListItemsToJson(this);

  ///是否已解锁
  bool isUnlocked() {
    if (type != "month") {
      return isUnlock == true;
    } else {

      print("解锁:${globalStoreData.mProperty.value?.isVip() == true}   ");
      return globalStoreData.mProperty.value?.isVip() == true;
    }
  }
}
