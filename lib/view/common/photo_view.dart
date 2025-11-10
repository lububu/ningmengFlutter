import 'dart:convert';
import 'dart:io';

import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/view/common/state.dart';

import 'logic.dart';

class PhotoViewPage extends StatelessWidget {
  PhotoViewPage({super.key});

  final PhotoViewLogic logic = Get.put(PhotoViewLogic());
  final PhotoViewState state = Get.find<PhotoViewLogic>().state;

  void _onBackClick() {
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.black,
        padding: EdgeInsets.only(top: state.statusBarHeight.value),
        width: double.infinity,
        height: double.infinity,
        child: Column(
          children: [
            _topWidget(context),
            const SizedBox(height: 26),
            _pagerWidget(),
          ],
        ),
      ),
    );
  }

  Widget _topWidget(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10, top: 5),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: _onBackClick,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Image.asset('assets/images/back_white_img.png'),
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Obx(
              () => Text(
                '${state.curIndex.value + 1}/${state.photoList.length}',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pagerWidget() {
    return Expanded(
        child: Obx(
      () => ExtendedImageGesturePageView.builder(
        controller: logic.pageController,
        itemCount: state.photoList.length,
        itemBuilder: (context, index) => _pageItemWidget(index),
        onPageChanged: (int index) {
          state.curIndex.value = index;
        },
      ),
    ));
  }

  Widget _pageItemWidget(int index) {
    final data = state.photoList[index];
    print("加载图片:${jsonEncode(data)} ${index} ${data.url}");
    gestureHandler(ExtendedImageState state) => GestureConfig(
          minScale: 0.6,
          maxScale: 3.0,
          animationMinScale: 0.6,
          animationMaxScale: 4.0,
          inPageView: true,
          initialAlignment: InitialAlignment.center,
        );
    if (data.url?.isNotEmpty == true) {
      return Container(
        child: ExtendedImage.network(
          data.url!,
          fit: BoxFit.contain,
          cache: true,
          mode: ExtendedImageMode.gesture,
          initGestureConfigHandler: gestureHandler,
        ),
      );
    }
    if (data.path?.isNotEmpty == true) {
      final pa = data.path!.replaceFirst("file://", "");
      return Container(
        child: ExtendedImage.file(
          File(pa),
          fit: BoxFit.contain,
          mode: ExtendedImageMode.gesture,
          initGestureConfigHandler: gestureHandler,
        ),
      );
    }
    if (data.imgData?.isNotEmpty == true) {
      return Container(
        child: ExtendedImage.memory(
          data.imgData!,
          fit: BoxFit.contain,
          mode: ExtendedImageMode.gesture,
          initGestureConfigHandler: gestureHandler,
        ),
      );
    }
    return const Image(image: AssetImage("assets/images/chat_empty_icon.png"));
  }
}
