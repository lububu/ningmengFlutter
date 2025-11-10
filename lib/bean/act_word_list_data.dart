import 'package:json_annotation/json_annotation.dart';

part 'act_word_list_data.g.dart';


@JsonSerializable()
class ActWordListData extends Object {

  @JsonKey(name: 'items')
  List<ActWordItems> items;

  ActWordListData(this.items,);

  factory ActWordListData.fromJson(Map<String, dynamic> srcJson) => _$ActWordListDataFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ActWordListDataToJson(this);

}


@JsonSerializable()
class ActWordItems extends Object {

  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'title')
  String title;

  ActWordItems(this.id,this.title,);

  factory ActWordItems.fromJson(Map<String, dynamic> srcJson) => _$ActWordItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ActWordItemsToJson(this);

}

  
