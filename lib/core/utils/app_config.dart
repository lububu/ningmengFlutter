import 'package:mika/core/utils/my_sp_util.dart';

class AppConfig {
  //首次安装时间戳
  static int get firstInstallDate {
    var time = MySPUtil.get<int?>("first_install_date");
    if (time == null) {
      time = DateTime.now().millisecondsSinceEpoch;
      MySPUtil.set("first_install_date", time);
    }
    return time;
  }

  static set firstInstallDate(int value) {
    MySPUtil.set("first_install_date", value);
  }

  //是否已显示好评弹窗
  static bool get isPositiveShow {
    return MySPUtil.get<bool>("is_position_review_show") ?? false;
  }

  static set isPositiveShow(bool value) {
    MySPUtil.set("is_position_review_show", value);
  }
}
