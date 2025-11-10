import 'package:jiffy/jiffy.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:mika/utils/timeUtils.dart';

part 'commemorate_data.g.dart';

@JsonSerializable(explicitToJson: true)
class CommemorateData {
  List<CommemorateItemsData>? items;

  CommemorateData({
    required this.items,
  });

  factory CommemorateData.fromJson(Map<String, dynamic> json) =>
      _$CommemorateDataFromJson(json);

  Map<String, dynamic> toJson() => _$CommemorateDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class CommemorateItemsData {
  int? id; //为0 那么就是领证日期，本地生成
  String? name;
  String? date;
  int? style; //样式
  bool? is_repeat;
  int? type; //0默认 1领证日期
  int? allNumCount;

  CommemorateItemsData({
    required this.id,
    required this.name,
    required this.date,
    required this.style,
    required this.is_repeat,
    required this.type,
    this.allNumCount,
  });

  factory CommemorateItemsData.fromJson(Map<String, dynamic> json) =>
      _$CommemorateItemsDataFromJson(json);

  Map<String, dynamic> toJson() => _$CommemorateItemsDataToJson(this);

  //添加计算方法  获取到下面的显示时间
  String getDateStr() {
    if (date == null || date == '') {
      final dateTime = Jiffy.now();
      // return Jiffy.now().format(pattern: 'yyyy.MM.dd');
      return '${dateTime.year}.${dateTime.month}.${dateTime.date}';
    }
    if (is_repeat == true) {
      final dateTime = Jiffy.parse(date!);

      return '每年${dateTime.month}.${dateTime.date}';
      // return Jiffy.parse(date!).format(pattern: '每年MM.dd');
    }
    final dateTime = Jiffy.parse(date!);
    // return Jiffy.parse(date!).format(pattern: 'yyyy.MM.dd');
    return '${dateTime.year}.${dateTime.month}.${dateTime.date}';
  }

  //添加方法，获取到已经xx天 还有xx天 今天
  CommemorateDateModel getModelDate() {
    final model = CommemorateDateModel();
    if (date == null || date == '') {
      return model;
    }

    DateTime todayT = DateTime.now();
    DateTime today = DateTime(todayT.year, todayT.month, todayT.day);

    DateTime targetDate = DateTime.parse(date!); // 原始目标日期

    var daysDiff = 0;

    //每年重复已打开
    if (is_repeat == true) {
      // 如果年份不同，则转换为今年的同月同日
      DateTime thisTargetDate =
          DateTime(today.year, targetDate.month, targetDate.day);
      daysDiff = thisTargetDate.difference(today).inDays;

      if (daysDiff < 0) {
        //超出了当天， 需要算明年的这个时候
        DateTime thisTargeDateTwo =
            DateTime(today.year + 1, targetDate.month, targetDate.day);
        daysDiff = thisTargeDateTwo.difference(today).inDays;
        daysDiff += 1;
      } else if (daysDiff > 0) {
      } else {}
    } else {
      daysDiff = TimeUtils.calculateNaturalDayDifference(
          targetDate, today); //targetDate.difference(today).inDays;
      if (type == 1) {
        if (daysDiff < 0) {
          daysDiff--;
        } else {
          daysDiff++;
        }
      }
    }

    model.endStr = '天';
    //领证日期
    if (type == 1) {
      if (daysDiff == 1) {
        model.centerStr = '今';
      } else {
        model.startStr = '已经';
        // model.startStr = daysDiff > 1 ? '还有' : '已经';

        model.centerStr = '${daysDiff.abs()}';
      }
    } else {
      if (daysDiff == 0) {
        model.centerStr = '今';
      } else {
        model.startStr = daysDiff > 0 ? '还有' : '已经';

        model.centerStr = '${daysDiff.abs()}';
      }
    }

    return model;
  }

  //获取类型， 是否是宽的
  bool get isWide {
    if (type == 1) {
      return false;
    }
    switch (style) {
      case 0:
        return false; //
      case 1:
        return false; //
      case 2:
        return false; //
      case 3:
        return false; //
      case 4:
        return true; //
      case 5:
        return true; //
      default:
        return false; //
    }
  }

//获取类型 的背景图
  String get imgPathStr {
    //领证纪念日
    if (type == 1) {
      return 'assets/images/commemorate_style_bg_1.png';
    }
    switch (style) {
      case 0:
        return 'assets/images/commemorate_style_bg_1.png'; //
      case 1:
        return 'assets/images/commemorate_style_bg_2.png'; //
      case 2:
        return 'assets/images/commemorate_style_bg_3.png'; //
      case 3:
        return 'assets/images/commemorate_style_bg_4.png'; //
      case 4:
        return 'assets/images/commemorate_style_bg_5.png'; //
      case 5:
        return 'assets/images/commemorate_style_bg_6.png'; //
      default:
        return 'assets/images/commemorate_style_bg_1.png'; //
    }
  }
}

class CommemorateDateModel {
  String startStr = '';
  String centerStr = '';
  String endStr = '';
}
