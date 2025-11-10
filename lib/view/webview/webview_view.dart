import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../core/widget/appbar/my_appbar.dart';
import 'webview_logic.dart';
import 'webview_state.dart';

/// 通用webview页
class WebviewPage extends StatelessWidget {
  WebviewPage({Key? key}) : super(key: key);

  final WebviewLogic logic = Get.put(WebviewLogic());
  final WebviewState state = Get.find<WebviewLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(kToolbarHeight),
          child: Obx(
            () => MyAppBar(context, false,
                title: state.title.value,
                paddingTop: MediaQuery.of(context).padding.top,
                bgColor: Colors.white),
          ),
        ),
        body: Column(
          children: [
            // 3
            Expanded(child: WebViewWidget(controller: state.webViewController))
          ],
        ));
  }
}
