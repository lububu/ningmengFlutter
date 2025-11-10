import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebviewState {
  WebviewState() {
    ///Initialize variables
  }

  /// webview控制器
  WebViewController webViewController = WebViewController();

  /// URL
  var url = ''.obs;

  ///标题
  var title = ''.obs;
}
