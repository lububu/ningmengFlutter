import 'dart:convert';
import 'dart:io';

import 'package:extended_image/extended_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import 'state.dart';

class PhotoViewLogic extends GetxController {
  final PhotoViewState state = PhotoViewState();

  late final ExtendedPageController pageController;

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    state.curIndex.value = Get.arguments['index'] ?? 0;
    final data = Get.arguments['data'];
    print("相册页面: ${data} ${jsonEncode(data).toString()}");
    state.photoList.addAll(data);
    pageController = ExtendedPageController(
      viewportFraction: 1,
      initialPage: state.curIndex.value,
    );
  }
}
