import 'package:intl/intl.dart';

extension DateTimeEx on DateTime {
  //  是否今天
  bool isToday() {
    final today = DateTime.now();
    return year == today.year && month == today.month && day == today.day;
  }

  //  是否同一天
  bool sameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  // 新增方法：计算两个日期之间的自然日天数差距
  int intervalOfNaturalDay(DateTime date2) {
    // 将两个日期都设置为当天的0点0分0秒
    final startOfDay1 = DateTime(year, month, day);
    final startOfDay2 = DateTime(date2.year, date2.month, date2.day);
    // 计算天数差距
    return startOfDay1.difference(startOfDay2).inDays;
  }

  String formatDateTime({String? partten = "yyyy-MM-dd HH:mm:ss"}) {
    return DateFormat(partten).format(this);
  }

  DateTime clearTime(){
    return DateTime(year, month, day);
  }
}
