// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'act_word_list_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActWordListData _$ActWordListDataFromJson(Map<String, dynamic> json) =>
    ActWordListData(
      (json['items'] as List<dynamic>)
          .map((e) => ActWordItems.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ActWordListDataToJson(ActWordListData instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

ActWordItems _$ActWordItemsFromJson(Map<String, dynamic> json) => ActWordItems(
      (json['id'] as num).toInt(),
      json['title'] as String,
    );

Map<String, dynamic> _$ActWordItemsToJson(ActWordItems instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };
