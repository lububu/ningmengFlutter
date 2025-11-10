// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'design_make_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DesignMakeBean _$DesignMakeBeanFromJson(Map<String, dynamic> json) =>
    DesignMakeBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => DesignMakeItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['theme_activity_user'] == null
          ? null
          : ThemeActivityUser.fromJson(
              json['theme_activity_user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DesignMakeBeanToJson(DesignMakeBean instance) =>
    <String, dynamic>{
      'items': instance.items,
      'theme_activity_user': instance.themeActivityUser,
    };

DesignMakeItem _$DesignMakeItemFromJson(Map<String, dynamic> json) =>
    DesignMakeItem(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['img'] as String?,
      (json['grade'] as num?)?.toInt(),
      json['pop_img'] as String?,
      (json['fish'] as num?)?.toInt(),
      (json['cate_id'] as num?)?.toInt(),
      json['cate'] == null
          ? null
          : Cate.fromJson(json['cate'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DesignMakeItemToJson(DesignMakeItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'img': instance.img,
      'grade': instance.grade,
      'pop_img': instance.popImg,
      'fish': instance.fish,
      'cate_id': instance.cateId,
      'cate': instance.cate,
    };

Cate _$CateFromJson(Map<String, dynamic> json) => Cate(
      (json['parent_cate_id'] as num?)?.toInt(),
      json['parent_cate_name'] as String?,
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
    );

Map<String, dynamic> _$CateToJson(Cate instance) => <String, dynamic>{
      'parent_cate_id': instance.parentCateId,
      'parent_cate_name': instance.parentCateName,
      'id': instance.id,
      'name': instance.name,
    };
