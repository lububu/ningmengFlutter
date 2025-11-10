// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mine_feedback_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MineFeedBackData _$MineFeedBackDataFromJson(Map<String, dynamic> json) =>
    MineFeedBackData(
      items: (json['items'] as List<dynamic>?)
          ?.map(
              (e) => MineFeedBackItemsData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MineFeedBackDataToJson(MineFeedBackData instance) =>
    <String, dynamic>{
      'items': instance.items?.map((e) => e.toJson()).toList(),
    };

MineFeedBackItemsData _$MineFeedBackItemsDataFromJson(
        Map<String, dynamic> json) =>
    MineFeedBackItemsData(
      id: (json['id'] as num?)?.toInt(),
      user_id: (json['user_id'] as num?)?.toInt(),
      text: json['text'] as String?,
      type: (json['type'] as num?)?.toInt(),
      channel: json['channel'] as String?,
      model: json['model'] as String?,
      create_time: json['create_time'] as String?,
    );

Map<String, dynamic> _$MineFeedBackItemsDataToJson(
        MineFeedBackItemsData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'text': instance.text,
      'type': instance.type,
      'channel': instance.channel,
      'model': instance.model,
      'create_time': instance.create_time,
    };
