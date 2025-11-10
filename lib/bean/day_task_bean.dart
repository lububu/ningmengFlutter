import 'package:get/get.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/user/user_center.dart';

import '../view/main/bean/store_data.dart';

part 'day_task_bean.g.dart';

@JsonSerializable()
class DayTaskBean extends Object {
  @JsonKey(name: 'user_task_ids')
  List<int>? userTaskIds;

  @JsonKey(name: 'items')
  List<ToDayTask>? items;

  DayTaskBean(
    this.userTaskIds,
    this.items,
  );

  factory DayTaskBean.fromJson(Map<String, dynamic> srcJson) =>
      _$DayTaskBeanFromJson(srcJson);

  Map<String, dynamic> toJson() => _$DayTaskBeanToJson(this);

  final decorationTask = ["放置3个家具", "放置3款墙饰", "放置3个摆件", "放置1个地饰", "更换1次硬装"];

  transDecoration() {
    items?.forEach((e) {
      e.isTaked = userTaskIds?.contains(e.id) ?? false;
    });

    final decorationItem =
        items?.firstWhereOrNull((item) => item.type == "decoration");
    if (decorationItem == null) {
      return;
    }

    final mika = Get.find<UserManager>().user?.mika?.mika_no ?? "";
    var finishIndex = MySPUtil.get<int>("decoration_interval_${mika}") ?? -1;
    if (!(decorationItem.isTaked ?? false) || finishIndex < 0) {
      finishIndex++;
    }
    finishIndex %= 5;
    decorationItem.type = "decoration_${finishIndex + 1}";
    decorationItem.title = decorationTask[finishIndex];
  }
}

@JsonSerializable()
class ToDayTask extends Object {
  @JsonKey(name: 'id')
  int? id;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'title')
  String? title;

  @JsonKey(name: 'times')
  int? times;

  @JsonKey(name: 'place')
  String? place;

  @JsonKey(name: 'award')
  Award? award;

  // 任务完成次数
  int? completedNum = 0;

  bool? isTaked = false;

  ToDayTask(this.id, this.type, this.title, this.times, this.place, this.award,
      {this.completedNum = 0, this.isTaked = false});

  factory ToDayTask.fromJson(Map<String, dynamic> srcJson) =>
      _$ToDayTaskFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ToDayTaskToJson(this);

  finishDecorationCache() {
    if (type?.startsWith(RegExp(r'^decoration')) == true) {
      final mika = Get.find<UserManager>().user?.mika?.mika_no ?? "";
      var finishIndex = MySPUtil.get<int>("decoration_interval_${mika}") ?? 0;
      MySPUtil.set("decoration_interval_${mika}", finishIndex);
    }
  }
}

@JsonSerializable()
class Award extends Object {
  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'count')
  int? count;

  @JsonKey(name: 'dataId')
  int? dataId;

  @JsonKey(name: 'furniture')
  Furniture? furniture;

  Award(
    this.type,
    this.count,
    this.dataId,
    this.furniture,
  );

  factory Award.fromJson(Map<String, dynamic> srcJson) =>
      _$AwardFromJson(srcJson);

  Map<String, dynamic> toJson() => _$AwardToJson(this);
}
