import 'package:device_info_plus/device_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/utils/app_utils.dart';
import '../../core/utils/my_toast_util.dart';

class VersionUtil {

  // 打开苹果应用商店
  static void launchIosAppStore() async {
    String urlStr = "https://apps.apple.com/cn/app/mika/id6742176282";

    if (await canLaunchUrl(Uri.parse(urlStr))) {
      await launchUrl(Uri.parse(urlStr));
    } else {
      print("无法跳转");
    }
  }
}
