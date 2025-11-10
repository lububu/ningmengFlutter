import 'package:json_annotation/json_annotation.dart'; 
  
part 'amway_list_bean.g.dart';


@JsonSerializable()
  class AmwayListBean extends Object {

  @JsonKey(name: 'items')
  List<AmwayItem>? items;

  AmwayListBean(this.items,);

  factory AmwayListBean.fromJson(Map<String, dynamic> srcJson) => _$AmwayListBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AmwayListBeanToJson(this);

}

  
@JsonSerializable()
  class AmwayItem extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'platform')
  String? platform;

  @JsonKey(name: 'rule')
  String? rule;

  @JsonKey(name: 'review_rule')
  String? reviewRule;

  @JsonKey(name: 'icon')
  String? icon;

  @JsonKey(name: 'tutorial_imgs')
  List<String>? tutorialImgs;

  @JsonKey(name: 'sort')
  int? sort;

  @JsonKey(name: 'tasks')
  List<AmwayItemTask>? tasks;

  AmwayItem(this.id,this.platform,this.rule,this.reviewRule,this.icon,this.tutorialImgs,this.sort,this.tasks,);

  factory AmwayItem.fromJson(Map<String, dynamic> srcJson) => _$AmwayItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AmwayItemToJson(this);

}

  
@JsonSerializable()
  class AmwayItemTask extends Object {

  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'platform_id')
  int? platformId;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'award_type')
  String? awardType;

  @JsonKey(name: 'title')
  String? title;

  @JsonKey(name: 'data_id')
  int? dataId;

  @JsonKey(name: 'furniture_img')
  String? furnitureImg;

  @JsonKey(name: 'qr_img')
  String? qrImg;

  @JsonKey(name: 'count')
  int? count;

  @JsonKey(name: 'sort')
  int? sort;

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'time')
  String? time;

  @JsonKey(name: 'reason')
  String? reason;

  AmwayItemTask(this.id,this.platformId,this.type,this.awardType,this.title,this.dataId,this.furnitureImg,this.qrImg,this.count,this.sort,this.status,this.time,this.reason,);

  factory AmwayItemTask.fromJson(Map<String, dynamic> srcJson) => _$AmwayItemTaskFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AmwayItemTaskToJson(this);

}

  
