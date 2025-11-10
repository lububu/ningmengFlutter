import 'package:json_annotation/json_annotation.dart';

part 'message_bean.g.dart';

@JsonSerializable()
class MessageBean extends Object {

  @JsonKey(name: 'items')
  List<MessageItem> items;

  MessageBean(
    this.items
  );

  factory MessageBean.fromJson(Map<String, dynamic> srcJson) =>
      _$MessageBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MessageBeanToJson(this);
}

@JsonSerializable()
class MessageItem extends Object {

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'content')
  String? content;

  @JsonKey(name: 'go_title')
  String? goTitle;

  @JsonKey(name: 'skip_title')
  String? skipTitle;

  @JsonKey(name: 'data_id')
  int? dataId;

  @JsonKey(name: 'mood')
  String? mood;

  MessageItem(
      this.type,
      this.content,
      this.goTitle,
      this.skipTitle,
      this.dataId,
      this.mood
      );

  factory MessageItem.fromJson(Map<String, dynamic> srcJson) =>
      _$MessageItemFromJson(srcJson);

  Map<String, dynamic> toJson() => _$MessageItemToJson(this);
}
