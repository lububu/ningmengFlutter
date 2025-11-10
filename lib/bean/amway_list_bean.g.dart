// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'amway_list_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AmwayListBean _$AmwayListBeanFromJson(Map<String, dynamic> json) =>
    AmwayListBean(
      (json['items'] as List<dynamic>?)
          ?.map((e) => AmwayItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AmwayListBeanToJson(AmwayListBean instance) =>
    <String, dynamic>{
      'items': instance.items,
    };

AmwayItem _$AmwayItemFromJson(Map<String, dynamic> json) => AmwayItem(
      (json['id'] as num?)?.toInt(),
      json['platform'] as String?,
      json['rule'] as String?,
      json['review_rule'] as String?,
      json['icon'] as String?,
      (json['tutorial_imgs'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      (json['sort'] as num?)?.toInt(),
      (json['tasks'] as List<dynamic>?)
          ?.map((e) => AmwayItemTask.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AmwayItemToJson(AmwayItem instance) => <String, dynamic>{
      'id': instance.id,
      'platform': instance.platform,
      'rule': instance.rule,
      'review_rule': instance.reviewRule,
      'icon': instance.icon,
      'tutorial_imgs': instance.tutorialImgs,
      'sort': instance.sort,
      'tasks': instance.tasks,
    };

AmwayItemTask _$AmwayItemTaskFromJson(Map<String, dynamic> json) =>
    AmwayItemTask(
      (json['id'] as num?)?.toInt(),
      (json['platform_id'] as num?)?.toInt(),
      json['type'] as String?,
      json['award_type'] as String?,
      json['title'] as String?,
      (json['data_id'] as num?)?.toInt(),
      json['furniture_img'] as String?,
      json['qr_img'] as String?,
      (json['count'] as num?)?.toInt(),
      (json['sort'] as num?)?.toInt(),
      (json['status'] as num?)?.toInt(),
      json['time'] as String?,
      json['reason'] as String?,
    );

Map<String, dynamic> _$AmwayItemTaskToJson(AmwayItemTask instance) =>
    <String, dynamic>{
      'id': instance.id,
      'platform_id': instance.platformId,
      'type': instance.type,
      'award_type': instance.awardType,
      'title': instance.title,
      'data_id': instance.dataId,
      'furniture_img': instance.furnitureImg,
      'qr_img': instance.qrImg,
      'count': instance.count,
      'sort': instance.sort,
      'status': instance.status,
      'time': instance.time,
      'reason': instance.reason,
    };
