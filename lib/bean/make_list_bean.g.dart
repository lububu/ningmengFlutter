// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'make_list_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MakeListBean _$MakeListBeanFromJson(Map<String, dynamic> json) => MakeListBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => MakeListItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    )..total = (json['total'] as num?)?.toInt();

Map<String, dynamic> _$MakeListBeanToJson(MakeListBean instance) =>
    <String, dynamic>{
      'total': instance.total,
      'items': instance.items,
    };

MakeListItem _$MakeListItemFromJson(Map<String, dynamic> json) => MakeListItem(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['img'] as String?,
      (json['grade'] as num?)?.toInt(),
      json['pop_img'] as String?,
      (json['create_time'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MakeListItemToJson(MakeListItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
      'grade': instance.grade,
      'pop_img': instance.popImg,
      'create_time': instance.createTime,
    };
