import 'package:json_annotation/json_annotation.dart';

part 'what_the_doodle_bean.g.dart';

/// 你画我猜画笔颜色
@JsonSerializable()
class WhatTheDoodleColorBean {
  WhatTheDoodleColorBean({
    this.color,
    this.isSelect,
  });

  /// 颜色
  int? color;

  /// 是否选择
  bool? isSelect;

  factory WhatTheDoodleColorBean.fromJson(Map<String, dynamic> json) =>
      _$WhatTheDoodleColorBeanFromJson(json);

  Map<String, dynamic> toJson() => _$WhatTheDoodleColorBeanToJson(this);
}

/// 你画我猜画笔粗细
@JsonSerializable()
class WhatTheDoodleSizeBean {
  WhatTheDoodleSizeBean({
    this.size,
    this.isSelect,
  });

  /// 粗细
  int? size;

  /// 是否选择
  bool? isSelect;

  factory WhatTheDoodleSizeBean.fromJson(Map<String, dynamic> json) =>
      _$WhatTheDoodleSizeBeanFromJson(json);

  Map<String, dynamic> toJson() => _$WhatTheDoodleSizeBeanToJson(this);
}
