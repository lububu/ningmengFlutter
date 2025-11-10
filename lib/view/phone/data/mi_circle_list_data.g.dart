// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mi_circle_list_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MiCircleListData _$MiCircleListDataFromJson(Map<String, dynamic> json) =>
    MiCircleListData(
      (json['items'] as List<dynamic>)
          .map((e) => CircleItems.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MiCircleListDataToJson(MiCircleListData instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

CircleItems _$CircleItemsFromJson(Map<String, dynamic> json) => CircleItems(
      (json['id'] as num).toInt(),
      (json['level'] as num?)?.toInt(),
      json['img'] as String?,
      json['name'] as String?,
      json['has_finished'] as bool?,
      (json['items'] as List<dynamic>?)
          ?.map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
    )..url = json['url'] as String?;

Map<String, dynamic> _$CircleItemsToJson(CircleItems instance) =>
    <String, dynamic>{
      'id': instance.id,
      'level': instance.level,
      'img': instance.img,
      'url': instance.url,
      'name': instance.name,
      'has_finished': instance.hasFinished,
      'items': instance.items,
    };

Items _$ItemsFromJson(Map<String, dynamic> json) => Items(
      json['role'] as String?,
      json['content'] as String?,
      img: json['img'] as String?,
      children: (json['children'] as List<dynamic>?)
          ?.map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
      motionTitle: json['emotion_title'] as String?,
      motionContent: json['emotion_text'] as String?,
      isOpenEmotion: json['isOpenEmotion'] as bool?,
    );

Map<String, dynamic> _$ItemsToJson(Items instance) => <String, dynamic>{
      'role': instance.role,
      'content': instance.content,
      'img': instance.img,
      'children': instance.children,
      'emotion_title': instance.motionTitle,
      'emotion_text': instance.motionContent,
      'isOpenEmotion': instance.isOpenEmotion,
    };

SelectCache _$SelectCacheFromJson(Map<String, dynamic> json) => SelectCache(
      (json['id'] as num).toInt(),
      (json['index'] as List<dynamic>?)
          ?.map((e) => Items.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SelectCacheToJson(SelectCache instance) =>
    <String, dynamic>{
      'id': instance.id,
      'index': instance.selectList,
    };
