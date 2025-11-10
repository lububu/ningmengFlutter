import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MailDetailsState {
  MailDetailsState() {
    ///Initialize variables
  }

  /// webview控制器
  WebViewController webViewController = WebViewController();

  // 信件内容
  var content = "".obs;

  // 信件时间
  var date = "".obs;

}
