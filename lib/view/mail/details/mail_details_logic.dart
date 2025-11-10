import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../user/user_center.dart';
import 'mail_details_state.dart';

class MailDetailsLogic extends GetxController {
  final MailDetailsState state = MailDetailsState();

  final UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    state.content.value = Get.parameters["content"] ?? "";
    state.date.value = Get.parameters["date"]?.substring(0,10) ?? "";
    state.webViewController.setJavaScriptMode(JavaScriptMode.unrestricted);
    state.webViewController.setJavaScriptMode(JavaScriptMode.unrestricted);
    state.webViewController.setNavigationDelegate(NavigationDelegate(
    onPageFinished: (_) async {
    // 注入 JavaScript 禁用视口缩放
    await state.webViewController.runJavaScript('''
            const meta = document.createElement('meta');
            meta.name = 'viewport';
            meta.content = 'width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no';
            document.getElementsByTagName('head')[0].appendChild(meta);
          ''');
    },
    ));
    state.webViewController.loadHtmlString(state.content.value.isNotEmpty ? state.content.value : "<h1></h1>");
  }
}
