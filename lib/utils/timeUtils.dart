// ignore_for_file: depend_on_referenced_packages, file_names

import 'package:intl/intl.dart';

class TimeUtils {
  static String getSecondToHour(int seconds) {
    Duration duration = Duration(seconds: seconds);
    if (seconds < 3600) {
      return getSecondToMinute(seconds);
    }
    return duration.toString().split('.').first;
  }

  static String getSecondToMinute(int seconds) {
    Duration duration = Duration(seconds: seconds);
    return '${duration.inMinutes.toString().padLeft(2, '0')}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}';
  }

  static String formatDateTime(DateTime dateTime,
      {String? partten = "yyyy-MM-dd HH:mm:ss"}) {
    return DateFormat(partten).format(dateTime);
  }

  static bool isSameDate(String? date1, String? date2) {
    //同一天,相同日期格式的字符串(yyyy-MM-dd HH:mm:ss)
    if (date1 == null || date2 == null) {
      return false;
    }
    if (date1.length >= 10 && date2.length >= 10) {
      return date1.substring(0, 10) == date2.substring(0, 10);
    }
    return false;
  }

  static bool isSameMonth(String? date1, String? date2) {
    //同月,相同日期格式的字符串(yyyy-MM-dd HH:mm:ss)
    if (date1 == null || date2 == null) {
      return false;
    }
    if (date1.length >= 7 && date2.length >= 7) {
      return date1.substring(0, 7) == date2.substring(0, 7);
    }
    return false;
  }

    /// 格式化成 "yyyy年MM月dd日" 的格式
  static String formatToYMD(String dateString) {
    try {
      DateTime dateTime = DateTime.parse(dateString);
      return DateFormat('yyyy年MM月dd日').format(dateTime);
    } catch (e) {
      return ''; // 解析错误时返回空字符串
    }
  }
  
  /// 格式化成 "yyyy年MM月dd日 HH:mm" 的格式
  static String formatToYMDHM(String dateString) {
    try {
      DateTime dateTime = DateTime.parse(dateString);
      return DateFormat('yyyy年MM月dd日 HH:mm').format(dateTime);
    } catch (e) {
      return ''; // 解析错误时返回空字符串
    }
  }

  /// 格式化成 "yyyy-MM-dd" 的格式
  static String formatToYMDWithDash(String dateString) {
     try {
      DateTime dateTime = DateTime.parse(dateString);
      return DateFormat('yyyy-MM-dd').format(dateTime);
    } catch (e) {
      return ''; // 返回空字符串
    }
  }
 /// 格式化成 "MM月dd日" 的格式
  static String formatToMD(String dateString) {
    try {
      DateTime dateTime = DateTime.parse(dateString);
      return DateFormat('MM月dd日').format(dateTime);
    } catch (e) {
      return ''; 
    }
  }


   static bool isToday(int timeStamp){
    //同一天,相同日期格式的字符串(yyyy-MM-dd HH:mm:ss)
    String timeDay = DateFormat('yyyy年MM月dd日').format(DateTime.fromMillisecondsSinceEpoch(timeStamp));
    return isSameDate(timeDay, getCurrentDateYMD());
  }

  

  /// 获取当前时间的 "yyyy年MM月dd日" 格式
  static String getCurrentDateYMD() {
  try {
      DateTime now = DateTime.now();
      return DateFormat('yyyy年MM月dd日').format(now);
    } catch (e) {
      return ''; 
    }
  }


  // 新增方法：计算两个日期之间的自然日天数差距
  static int calculateNaturalDayDifference(DateTime date1, DateTime date2) {
    // 将两个日期都设置为当天的0点0分0秒
    final startOfDay1 = DateTime(date1.year, date1.month, date1.day);
    final startOfDay2 = DateTime(date2.year, date2.month, date2.day);
    // 计算天数差距
    return startOfDay1.difference(startOfDay2).inDays;
  }
}
