import 'package:json_annotation/json_annotation.dart';
import 'package:mika/view/main/bean/store_data.dart';

part 'phone_store.g.dart';

@JsonSerializable()
class PhoneStoreData extends Object {
  PhoneStoreData({this.items, this.time =0});

  List<Furniture>? items;
  int time;

  factory PhoneStoreData.fromJson(Map<String, dynamic> srcJson) =>
      _$PhoneStoreDataFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PhoneStoreDataToJson(this);
}


