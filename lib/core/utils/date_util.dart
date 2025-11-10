/// 日期和时间处理工具类
class DateUtil{

  /// 根据日期得到对应星座，
  static String setConstellation(String date){

    String constellation = '';

    if(date.isNotEmpty){
      DateTime dateTime = DateTime.parse("${date.substring(0,4)}-${date.substring(5,7)}-${date.substring(8,10)}");
      const String capricorn = '摩羯座'; // 摩羯座（12月22日～1月19日）
      const String aquarius = '水瓶座'; // 水瓶座（1月20日～2月18日）
      const String pisces = '双鱼座'; // 双鱼座（2月19日～3月20日）
      const String aries = '白羊座'; // 白羊座（3月21日～4月19日）
      const String taurus = '金牛座'; // 金牛座（4月20～5月20日）
      const String gemini = '双子座'; // 双子座（5月21日～6月21日）
      const String cancer = '巨蟹座'; // 巨蟹座（6月22日～7月22日）
      const String leo = '狮子座'; // 狮子座（7月23日～8月22日）
      const String virgo = '处女座'; // 处女座（8月23日～9月22日）
      const String libra = '天秤座'; // 天秤座（9月23日～10月23日）
      const String scorpio = '天蝎座'; // 天蝎座（10月24日～11月22日）
      const String sagittarius = '射手座'; // 射手座（11月23日～12月21日）

      int month = dateTime.month;
      int day = dateTime.day;

      switch (month) {
        case DateTime.january:
          constellation = day < 20 ? capricorn : aquarius;
          break;
        case DateTime.february:
          constellation = day < 19 ? aquarius : pisces;
          break;
        case DateTime.march:
          constellation = day < 21 ? pisces : aries;
          break;
        case DateTime.april:
          constellation = day < 20 ? aries : taurus;
          break;
        case DateTime.may:
          constellation = day < 21 ? taurus : gemini;
          break;
        case DateTime.june:
          constellation = day < 22 ? gemini : cancer;
          break;
        case DateTime.july:
          constellation = day < 23 ? cancer : leo;
          break;
        case DateTime.august:
          constellation = day < 23 ? leo : virgo;
          break;
        case DateTime.september:
          constellation = day < 23 ? virgo : libra;
          break;
        case DateTime.october:
          constellation = day < 24 ? libra : scorpio;
          break;
        case DateTime.november:
          constellation = day < 23 ? scorpio : sagittarius;
          break;
        case DateTime.december:
          constellation = day < 22 ? sagittarius : capricorn;
          break;
      }
    }
    return constellation;
  }

  /// 日期转年龄
  static String getAgeByBri(DateTime brt){
    int age = 0;
    DateTime dateTime = DateTime.now();
    if (dateTime.isBefore(brt)) { //出生日期晚于当前时间，无法计算
      return '出生日期不正确';
    }
    int yearNow = dateTime.year;  //当前年份
    int monthNow = dateTime.month;  //当前月份
    int dayOfMonthNow = dateTime.day; //当前日期

    int yearBirth = brt.year;
    int monthBirth = brt.month;
    int dayOfMonthBirth = brt.day;
    age = yearNow - yearBirth;   //计算整岁数
    if (monthNow <= monthBirth) {
      if (monthNow == monthBirth) {
        if (dayOfMonthNow < dayOfMonthBirth) age--;//当前日期在生日之前，年龄减一
      } else {
        age--;//当前月份在生日之前，年龄减一
      }
    }
    return age.toString();
  }

  /// 获取本周第一天和最后一天
  static List getFirsToLastWeek(){
    var weeks = [];
    DateTime now = DateTime.now();
    DateTime currentDate = DateTime(now.year, now.month, now.day);

    // 计算本周第一天（周一）
    DateTime firstDayOfWeek = currentDate.subtract(Duration(days: currentDate.weekday - 1));

    // 计算本周最后一天（周日）
    DateTime lastDayOfWeek = firstDayOfWeek.add(const Duration(days: 6));

    String start = firstDayOfWeek.toString().substring(0,10);
    String end = lastDayOfWeek.toString().substring(0,10);

    print('本周第一天: $start');
    print('本周最后一天: $end');

    weeks.add(start);
    weeks.add(end);
    return weeks;
  }

  /// 将时间转为今天、昨天、更早
  static String getDate(String dateOriginal) {
    // 现在的日期
    var today = DateTime.now();
    // 今天的23:59:59
    var standardDate = DateTime(today.year, today.month, today.day, 23, 59, 59);
    // 传入的日期与今天的23:59:59秒进行比较
    Duration diff = standardDate.difference(DateTime.parse(dateOriginal));
    if (diff < const Duration(days: 1)) {
      // 今天
      // 09:20
      // dateOriginal.substring(11, 16);
      return '今天${dateOriginal.substring(11, 16)}';
    } else if (diff >= const Duration(days: 1) && diff < const Duration(days: 2)) {
      // 昨天
      // 昨天09:20
      // "昨天 " + dateOriginal.substring(11, 16);
      return '昨天${dateOriginal.substring(11, 16)}';
    } else { // 更前
      if(today.year.toString() == dateOriginal.substring(0, 4)){ // 当年
        return dateOriginal.substring(5,16).toString();
      }else{ // 往年
        return dateOriginal.substring(0, 16);
      }
    }
  }

  /// 得到当前时间是早上、中午、下午、晚上
  static String getTimePeriod() {
    final DateTime now = DateTime.now();

    final int totalMinutes = now.hour * 60 + now.minute;

    // 定义时间段的分钟范围
    const int morningStart = 4 * 60 + 30;  // 04:30 = 270分钟
    const int morningEnd = 10 * 60 + 29;   // 10:29 = 629分钟
    const int noonEnd = 15 * 60 + 29;      // 15:29 = 929分钟
    const int afternoonEnd = 18 * 60 + 29; // 18:29 = 1109分钟

    if (totalMinutes >= morningStart && totalMinutes <= morningEnd) {
      return '早上';
    } else if (totalMinutes > morningEnd && totalMinutes <= noonEnd) {
      return '中午';
    } else if (totalMinutes > noonEnd && totalMinutes <= afternoonEnd) {
      return '下午';
    } else {
      // 处理跨天情况（18:30 ~ 04:29）
      return '晚上';
    }
  }
}