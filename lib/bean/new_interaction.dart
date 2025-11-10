import 'package:json_annotation/json_annotation.dart';

part 'new_interaction.g.dart';

@JsonSerializable()
class NewInteraction extends Object {
  @JsonKey(name: 'animation')
  Animation? animation;

  @JsonKey(name: 'item_id')
  int? itemId;

  ///互动剩余时间毫秒
  @JsonKey(name: 'detail_expire_span')
  int? detailExpire;

  @JsonKey(name: 'is_pause')
  bool? isPause;

  @JsonKey(name: 'detail')
  Detail? detail;

  NewInteraction({
    this.animation,
    this.itemId,
    this.detailExpire,
    this.isPause,
    this.detail,
  });

  factory NewInteraction.fromJson(Map<String, dynamic> srcJson) =>
      _$NewInteractionFromJson(srcJson);

  Map<String, dynamic> toJson() => _$NewInteractionToJson(this);

  bool valid() {
    final time = detailExpire ?? animation?.animationExpire ?? 0;
    return time > 0;
  }

  int getSurplusTime() {
    return detailExpire ?? animation?.animationExpire ?? 0;
  }

  String getTypeName() {
    if (detail != null) {
      switch (detail!.type) {
        case 'pin':
          return '零花钱';
        case 'wash':
          return '清洁';
        case 'daily':
          return "日常状态";

        case 'riddle':
          return "emoji猜成语";
        case 'teaser':
          return "最强大脑";
        case 'brain':
          return "脑力全开";
        case 'stalk':
          return "梗图挑战";
        case 'meme':
          return "猫meme小剧场";

        case 'dialog':
          return "对话";
        default:
          return detail!.type ?? "";
      }
    } else {
      switch (animation?.animationType) {
        case 'daily':
          return "日常状态";
        default:
          return "互动只有动画";
      }
    }
  }

  String getName() {
    if (detail != null) {
      return detail!.name ?? "";
    } else {
      return animation?.name ?? "";
    }
  }
}

@JsonSerializable()
class Animation extends Object {
  @JsonKey(name: 'animation_type')
  String? animationType;

  @JsonKey(name: 'animation_url')
  String? animationUrl;

  @JsonKey(name: 'name')
  String? name;

  ///互动剩余时间毫秒
  @JsonKey(name: 'animation_expire_span')
  int? animationExpire;

  @JsonKey(name: 'animation_title')
  String? animationTitle;

  @JsonKey(name: 'animation_content')
  String? animationContent;

  Animation({
    this.animationType,
    this.animationUrl,
    this.animationExpire,
    this.animationTitle,
    this.animationContent,
  });

  factory Animation.fromJson(Map<String, dynamic> srcJson) =>
      _$AnimationFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AnimationToJson(this);
}

@JsonSerializable()
class Detail extends Object {
  @JsonKey(name: 'fish')
  int? fish;

  /// riddle：emoji猜成语,teaser：最强大脑,pin：给零花钱,wash：洗澡,brain：脑力挑战,stalk：梗图挑战
  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'items')
  List<Children>? items;

  Detail({
    this.fish,
    this.type,
    this.items,
  });

  factory Detail.fromJson(Map<String, dynamic> srcJson) =>
      _$DetailFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DetailToJson(this);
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

  @JsonKey(name: 'can_pause')
  bool? canPause;

  @JsonKey(name: 'children')
  List<Children>? children;

  Children({
    this.content,
    this.type,
    this.isRight,
    this.canPause,
    this.children,
  });

  factory Children.fromJson(Map<String, dynamic> srcJson) =>
      _$ChildrenFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ChildrenToJson(this);
}
