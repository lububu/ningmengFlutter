// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interaction_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InteractionBean _$InteractionBeanFromJson(Map<String, dynamic> json) =>
    InteractionBean(
      (json['id'] as num?)?.toInt(),
      json['interaction'] == null
          ? null
          : Interaction.fromJson(json['interaction'] as Map<String, dynamic>),
      (json['items'] as List<dynamic>?)
          ?.map((e) => Children.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$InteractionBeanToJson(InteractionBean instance) =>
    <String, dynamic>{
      'id': instance.id,
      'interaction': instance.interaction,
      'items': instance.items,
    };

Interaction _$InteractionFromJson(Map<String, dynamic> json) => Interaction(
      (json['id'] as num?)?.toInt(),
      json['trigger_mode'] as String?,
      json['animation_url'] as String?,
      json['type'] as String?,
      (json['duration'] as num?)?.toInt(),
      (json['awards'] as List<dynamic>?)
          ?.map((e) => Awards.fromJson(e as Map<String, dynamic>))
          .toList(),
      startTime: (json['startTime'] as num?)?.toInt() ?? 0,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$InteractionToJson(Interaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'trigger_mode': instance.triggerMode,
      'animation_url': instance.animationUrl,
      'type': instance.type,
      'name': instance.name,
      'duration': instance.duration,
      'awards': instance.awards,
      'startTime': instance.startTime,
    };

Children _$ChildrenFromJson(Map<String, dynamic> json) => Children(
      (json['id'] as num?)?.toInt(),
      (json['interaction_id'] as num?)?.toInt(),
      (json['parent_id'] as num?)?.toInt(),
      json['type'] as String?,
      json['title'] as String?,
      json['content'] as String?,
      (json['fish'] as num?)?.toInt(),
      json['is_right'] as bool?,
      (json['children'] as List<dynamic>?)
          ?.map((e) => Children.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ChildrenToJson(Children instance) => <String, dynamic>{
      'id': instance.id,
      'interaction_id': instance.interactionId,
      'parent_id': instance.parentId,
      'type': instance.type,
      'title': instance.title,
      'content': instance.content,
      'fish': instance.fish,
      'is_right': instance.isRight,
      'children': instance.children,
    };
