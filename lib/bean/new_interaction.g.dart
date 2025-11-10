// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'new_interaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewInteraction _$NewInteractionFromJson(Map<String, dynamic> json) =>
    NewInteraction(
      animation: json['animation'] == null
          ? null
          : Animation.fromJson(json['animation'] as Map<String, dynamic>),
      itemId: (json['item_id'] as num?)?.toInt(),
      detailExpire: (json['detail_expire_span'] as num?)?.toInt(),
      isPause: json['is_pause'] as bool?,
      detail: json['detail'] == null
          ? null
          : Detail.fromJson(json['detail'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NewInteractionToJson(NewInteraction instance) =>
    <String, dynamic>{
      'animation': instance.animation,
      'item_id': instance.itemId,
      'detail_expire_span': instance.detailExpire,
      'is_pause': instance.isPause,
      'detail': instance.detail,
    };

Animation _$AnimationFromJson(Map<String, dynamic> json) => Animation(
      animationType: json['animation_type'] as String?,
      animationUrl: json['animation_url'] as String?,
      animationExpire: (json['animation_expire_span'] as num?)?.toInt(),
      animationTitle: json['animation_title'] as String?,
      animationContent: json['animation_content'] as String?,
    )..name = json['name'] as String?;

Map<String, dynamic> _$AnimationToJson(Animation instance) => <String, dynamic>{
      'animation_type': instance.animationType,
      'animation_url': instance.animationUrl,
      'name': instance.name,
      'animation_expire_span': instance.animationExpire,
      'animation_title': instance.animationTitle,
      'animation_content': instance.animationContent,
    };

Detail _$DetailFromJson(Map<String, dynamic> json) => Detail(
      fish: (json['fish'] as num?)?.toInt(),
      type: json['type'] as String?,
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => Children.fromJson(e as Map<String, dynamic>))
          .toList(),
    )..name = json['name'] as String?;

Map<String, dynamic> _$DetailToJson(Detail instance) => <String, dynamic>{
      'fish': instance.fish,
      'type': instance.type,
      'name': instance.name,
      'items': instance.items,
    };

Children _$ChildrenFromJson(Map<String, dynamic> json) => Children(
      content: json['content'] as String?,
      type: json['type'] as String?,
      isRight: json['is_right'] as bool?,
      canPause: json['can_pause'] as bool?,
      children: (json['children'] as List<dynamic>?)
          ?.map((e) => Children.fromJson(e as Map<String, dynamic>))
          .toList(),
    )
      ..id = (json['id'] as num?)?.toInt()
      ..interactionId = (json['interaction_id'] as num?)?.toInt()
      ..parentId = (json['parent_id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..fish = (json['fish'] as num?)?.toInt();

Map<String, dynamic> _$ChildrenToJson(Children instance) => <String, dynamic>{
      'id': instance.id,
      'interaction_id': instance.interactionId,
      'parent_id': instance.parentId,
      'type': instance.type,
      'title': instance.title,
      'content': instance.content,
      'fish': instance.fish,
      'is_right': instance.isRight,
      'can_pause': instance.canPause,
      'children': instance.children,
    };
