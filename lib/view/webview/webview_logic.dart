import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'webview_state.dart';

class WebviewLogic extends GetxController {
  final WebviewState state = WebviewState();

  @override
  void onInit() {
    super.onInit();
    state.url.value = Get.parameters['url'] ?? '';
    state.title.value = Get.parameters['title'] ?? '';

    state.webViewController
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..enableZoom(true)
      ..loadRequest(Uri.parse(state.url.value));

    state.webViewController.setUserAgent(
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/119.0.0.0 Safari/537.36 Edg/119.0.0.0'
    );

    // getUrlTitle();
  }

  // Future<void> getUrlTitle() async {
  //   state.title.value = await state.webViewController.getTitle() ?? '';
  // }
}
