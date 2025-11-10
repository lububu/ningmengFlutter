import 'package:json_annotation/json_annotation.dart';

part 'emoj_result.g.dart';

@JsonSerializable()
class EmojResult extends Object {

  List<Items>? items;

  EmojResult(this.items,);

  factory EmojResult.fromJson(Map<String, dynamic> srcJson) =>
      _$EmojResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$EmojResultToJson(this);

}


@JsonSerializable()
class Items extends Object {

  int? id;

  String? name;

  String? icon;

  int? sort;

  bool? display;

  List<Emojis>? emojis;

  Items({
    this.id,
    this.name,
    this.icon,
    this.sort,
    this.display,
    this.emojis,
  });

  factory Items.fromJson(Map<String, dynamic> srcJson) =>
      _$ItemsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ItemsToJson(this);

}


@JsonSerializable()
class Emojis extends Object {

  int id;

  String? name;

  int? cate;

  String? image;

  int? sort;

  bool? display;

  Emojis(this.id, this.name, this.cate, this.image, this.sort, this.display,);

  factory Emojis.fromJson(Map<String, dynamic> srcJson) =>
      _$EmojisFromJson(srcJson);

  Map<String, dynamic> toJson() => _$EmojisToJson(this);

}

  
