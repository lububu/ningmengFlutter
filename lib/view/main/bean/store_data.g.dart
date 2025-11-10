// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoreData _$StoreDataFromJson(Map<String, dynamic> json) => StoreData(
      (json['parent_cates'] as List<dynamic>)
          .map((e) => ParentCates.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['furniture'] as List<dynamic>)
          .map((e) => Furniture.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StoreDataToJson(StoreData instance) => <String, dynamic>{
      'parent_cates': instance.parentCates,
      'furniture': instance.furniture,
    };

ParentCates _$ParentCatesFromJson(Map<String, dynamic> json) => ParentCates(
      (json['id'] as num).toInt(),
      json['name'] as String,
      (json['cates'] as List<dynamic>)
          .map((e) => Cates.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ParentCatesToJson(ParentCates instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'cates': instance.cates,
    };

Cates _$CatesFromJson(Map<String, dynamic> json) => Cates(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      json['icon'] as String?,
      (json['parent_id'] as num?)?.toInt(),
      (json['parent_cate_id'] as num?)?.toInt(),
      json['parent_cate_name'] as String?,
    );

Map<String, dynamic> _$CatesToJson(Cates instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': instance.icon,
      'parent_id': instance.parentId,
      'parent_cate_id': instance.parentCateId,
      'parent_cate_name': instance.parentCateName,
    };

Furniture _$FurnitureFromJson(Map<String, dynamic> json) => Furniture(
      id: (json['id'] as num?)?.toInt() ?? 0,
      height: (json['height'] as num?)?.toInt() ?? 0,
      name: json['name'] as String?,
      img: json['img'] as String?,
      x: (json['x'] as num?)?.toDouble() ?? 0,
      y: (json['y'] as num?)?.toDouble() ?? 0,
      anchorX: (json['anchor_x'] as num?)?.toDouble() ?? 0,
      anchorY: (json['anchor_y'] as num?)?.toDouble() ?? 0,
      level: (json['level'] as num?)?.toInt(),
      limitRange: json['limit_range'] as String?,
      moveAble: json['move_able'] as bool?,
      fish: (json['fish'] as num?)?.toInt(),
      width: (json['width'] as num?)?.toInt() ?? 0,
      type: json['type'] as String? ?? "0",
      popImg: json['pop_img'] as String?,
      count: (json['count'] as num?)?.toInt() ?? 0,
      isEditable: json['isEditable'] as bool? ?? true,
      cateId: (json['cate_id'] as num?)?.toInt() ?? 0,
      cate: json['cate'] == null
          ? null
          : Cates.fromJson(json['cate'] as Map<String, dynamic>),
      url: json['url'] as String?,
      usedCount: (json['usedCount'] as num?)?.toInt() ?? 0,
      mirrorChanged: json['mirror_changed'] as bool? ?? false,
      mirrorChangAble: json['mirror_chang_able'] as bool? ?? true,
      fromStore: json['fromStore'] as bool? ?? false,
      parentType: (json['parentType'] as num?)?.toInt(),
      update_timestamp: (json['update_timestamp'] as num?)?.toInt(),
      grade: (json['grade'] as num?)?.toInt(),
      isClicked: json['isClicked'] as bool? ?? false,
    )
      ..click_img = json['click_img'] as String?
      ..click_url = json['click_url'] as String?
      ..discount = (json['discount'] as num?)?.toDouble()
      ..discountedFish = (json['discountedFish'] as num?)?.toInt();

Map<String, dynamic> _$FurnitureToJson(Furniture instance) => <String, dynamic>{
      'id': instance.id,
      'parentType': instance.parentType,
      'type': instance.type,
      'cate_id': instance.cateId,
      'name': instance.name,
      'img': instance.img,
      'pop_img': instance.popImg,
      'x': instance.x,
      'y': instance.y,
      'anchor_x': instance.anchorX,
      'anchor_y': instance.anchorY,
      'level': instance.level,
      'limit_range': instance.limitRange,
      'move_able': instance.moveAble,
      'mirror_changed': instance.mirrorChanged,
      'mirror_chang_able': instance.mirrorChangAble,
      'fish': instance.fish,
      'count': instance.count,
      'width': instance.width,
      'height': instance.height,
      'url': instance.url,
      'click_img': instance.click_img,
      'click_url': instance.click_url,
      'isClicked': instance.isClicked,
      'isEditable': instance.isEditable,
      'cate': instance.cate,
      'usedCount': instance.usedCount,
      'fromStore': instance.fromStore,
      'update_timestamp': instance.update_timestamp,
      'grade': instance.grade,
      'discount': instance.discount,
      'discountedFish': instance.discountedFish,
    };

DecorationData _$DecorationDataFromJson(Map<String, dynamic> json) =>
    DecorationData(
      json['decorations'] as String,
    );

Map<String, dynamic> _$DecorationDataToJson(DecorationData instance) =>
    <String, dynamic>{
      'decorations': instance.decorations,
    };
