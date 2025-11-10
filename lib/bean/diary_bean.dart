import 'package:json_annotation/json_annotation.dart'; 
  
part 'diary_bean.g.dart';

@JsonSerializable()
  class DiaryBean extends Object {

  @JsonKey(name: 'items')
  List<DiaryItemBean> items;

  DiaryBean(this.items,);

  factory DiaryBean.fromJson(Map<String, dynamic> srcJson) => _$DiaryBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DiaryBeanToJson(this);

}

  
@JsonSerializable()
  class DiaryItemBean extends Object {

  @JsonKey(name: 'id')
  int id;

  @JsonKey(name: 'user_code')
  String userCode;

  @JsonKey(name: 'name')
  String name;

  @JsonKey(name: 'mood')
  String mood;

  @JsonKey(name: 'content')
  String content;

  @JsonKey(name: 'image')
  String image;

  @JsonKey(name: 'time')
  String time;

  @JsonKey(name: 'comments')
  List<Comments> comments;

  DiaryItemBean(this.id,this.userCode,this.name,this.mood,this.content,this.image,this.time,this.comments,);

  factory DiaryItemBean.fromJson(Map<String, dynamic> srcJson) => _$DiaryItemBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DiaryItemBeanToJson(this);

}

  
@JsonSerializable()
  class Comments extends Object {

  @JsonKey(name: 'user_code')
  String userCode;

  @JsonKey(name: 'content')
  String content;

  @JsonKey(name: 'time')
  String time;

  Comments(this.userCode,this.content,this.time,);

  factory Comments.fromJson(Map<String, dynamic> srcJson) => _$CommentsFromJson(srcJson);

  Map<String, dynamic> toJson() => _$CommentsToJson(this);

}

extension DiaryItemBeanEx on DiaryItemBean {
  // 得到日
  String getDay() {
    return time.substring(8,10);
  }

  // 得到年月
  String getYearMonth() {
    return '${time.substring(0,4)}年${time.substring(5,7)}月' ;
  }
}

  
