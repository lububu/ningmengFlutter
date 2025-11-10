// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'what_the_doodle_bean.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WhatTheDoodleColorBean _$WhatTheDoodleColorBeanFromJson(
        Map<String, dynamic> json) =>
    WhatTheDoodleColorBean(
      color: (json['color'] as num?)?.toInt(),
      isSelect: json['isSelect'] as bool?,
    );

Map<String, dynamic> _$WhatTheDoodleColorBeanToJson(
        WhatTheDoodleColorBean instance) =>
    <String, dynamic>{
      'color': instance.color,
      'isSelect': instance.isSelect,
    };

WhatTheDoodleSizeBean _$WhatTheDoodleSizeBeanFromJson(
        Map<String, dynamic> json) =>
    WhatTheDoodleSizeBean(
      size: (json['size'] as num?)?.toInt(),
      isSelect: json['isSelect'] as bool?,
    );

Map<String, dynamic> _$WhatTheDoodleSizeBeanToJson(
        WhatTheDoodleSizeBean instance) =>
    <String, dynamic>{
      'size': instance.size,
      'isSelect': instance.isSelect,
    };
