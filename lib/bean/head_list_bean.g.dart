// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'head_list_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HeadListBean _$HeadListBeanFromJson(Map<String, dynamic> json) => HeadListBean(
      (json['heads'] as List<dynamic>?)
          ?.map((e) => Heads.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$HeadListBeanToJson(HeadListBean instance) =>
    <String, dynamic>{
      'heads': instance.heads,
    };

Heads _$HeadsFromJson(Map<String, dynamic> json) => Heads(
      (json['imgs'] as List<dynamic>?)?.map((e) => e as String).toList(),
      json['name'] as String?,
      selectIndex: (json['selectIndex'] as num?)?.toInt() ?? -1,
    );

Map<String, dynamic> _$HeadsToJson(Heads instance) => <String, dynamic>{
      'imgs': instance.imgs,
      'name': instance.name,
      'selectIndex': instance.selectIndex,
    };
