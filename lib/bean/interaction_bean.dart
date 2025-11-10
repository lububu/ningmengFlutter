import 'package:json_annotation/json_annotation.dart';
import 'package:mika/bean/sign_contract_result.dart';

part 'interaction_bean.g.dart';

@JsonSerializable()
class InteractionBean extends Object {
  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'interaction')
  Interaction? interaction;

  @JsonKey(name: 'items')
  List<Children>? items;

  InteractionBean(
    this.id,
    this.interaction,
    this.items,
  );

  ///是否还有效
  valid() {
    if (interaction == null) {
      return false;
    }
    final endTime = interaction!.startTime +
        Duration(minutes: interaction!.duration ?? 0).inMilliseconds;
    return endTime > DateTime.now().millisecondsSinceEpoch;
  }

  Children? findChild(int id) {
    return _findChild(id, items);
  }

  _findChild(int id, List<Children>? items) {
    if (items?.isNotEmpty != true) {
      return null;
    }
    for (Children element in items!) {
      if (element.id == id) {
        return element;
      }
      return _findChild(id, element.children);
    }
  }

  factory InteractionBean.fromJson(Map<String, dynamic> srcJson) =>
      _$InteractionBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$InteractionBeanToJson(this);
}

@JsonSerializable()
class Interaction extends Object {
  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'trigger_mode')
  String? triggerMode;

  @JsonKey(name: 'animation_url')
  String? animationUrl;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'name')
  String? name;

  ///有效时间，分钟
  @JsonKey(name: 'duration')
  int? duration;

  @JsonKey(name: 'awards')
  List<Awards>? awards;

  ///开始时间
  int startTime = 0;

  Interaction(this.id, this.triggerMode, this.animationUrl, this.type,
      this.duration, this.awards,
      {this.startTime = 0, this.name});

  factory Interaction.fromJson(Map<String, dynamic> srcJson) =>
      _$InteractionFromJson(srcJson);

  Map<String, dynamic> toJson() => _$InteractionToJson(this);

  getTypeName() {
    switch (type) {
      case 'guess':
        return '猜猜猜猜';
      case 'pin':
        return '零花钱';
      case 'wash':
        return '清洁';
      case 'daily':
        return "日常状态";
      case 'dialog':
        return "对话";
      default:
        return type;
    }
  }
}

@JsonSerializable()
class Children extends Object {
  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'interaction_id')
  int? interactionId;

  @JsonKey(name: 'parent_id')
  int? parentId;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'title')
  String? title;

  @JsonKey(name: 'content')
  String? content;

  @JsonKey(name: 'fish')
  int? fish;

  @JsonKey(name: 'is_right')
  bool? isRight;

  @JsonKey(name: 'children')
  List<Children>? children;

  Children(
    this.id,
    this.interactionId,
    this.parentId,
    this.type,
    this.title,
    this.content,
    this.fish,
    this.isRight,
    this.children,
  );

  factory Children.fromJson(Map<String, dynamic> srcJson) =>
      _$ChildrenFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ChildrenToJson(this);
}
