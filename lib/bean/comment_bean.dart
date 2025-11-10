import 'package:json_annotation/json_annotation.dart'; 
  
part 'comment_bean.g.dart';

@JsonSerializable()
  class CommentBean extends Object {

  @JsonKey(name: 'status')
  int? status;

  @JsonKey(name: 'keywords')
  List<String>? keywords;

  CommentBean(this.status,this.keywords,);

  factory CommentBean.fromJson(Map<String, dynamic> srcJson) => _$CommentBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CommentBeanToJson(this);

}

  
