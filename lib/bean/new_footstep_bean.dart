import 'package:json_annotation/json_annotation.dart';

import 'mika_footstep_bean.dart';
  
part 'new_footstep_bean.g.dart';


@JsonSerializable()
  class NewFootstepBean extends Object {

  @JsonKey(name: 'items')
  List<MikaFootstepItems>? items;

  NewFootstepBean(this.items,);

  factory NewFootstepBean.fromJson(Map<String, dynamic> srcJson) => _$NewFootstepBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$NewFootstepBeanToJson(this);

}

  
