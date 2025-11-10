import 'dart:io';

import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../utils/utils.dart';
import '../common/photo_data.dart';
import 'logic.dart';
import 'state.dart';

class NewImageDetailPage extends StatelessWidget {
  NewImageDetailPage({Key? key}) : super(key: key);

  final NewImageDetailLogic logic = Get.put(NewImageDetailLogic());
  final NewImageDetailState state = Get.find<NewImageDetailLogic>().state;

  void _onBackClick() {
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                repeat: ImageRepeat.repeat,
                image: AssetImage(
                  assetPath("gird_bg.webp"),
                ))),
        width: double.infinity,
        height: double.infinity,
        child: Column(
          children: [
            _topWidget(context),
            const SizedBox(height: 10),
            _pagerWidget(),
          ],
        ),
      ),
    );
  }

  Widget _topWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          left: 10, right: 10, top: 5 + state.statusBarHeight.value),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: _onBackClick,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Image.asset('assets/images/appbar_back.png'),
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
        reverse:  true,
        itemBuilder: (context, index) {
          final data = state.photoList[index];
          return Stack(
            alignment: Alignment.center,
            fit: StackFit.expand,
            children: [
              _pageItemWidget(data),
              Positioned(
                  right: 16.w,
                  bottom: 120.w,
                  child: GestureDetector(
                    onTap: () {
                      logic.saveImage(Get.context!, data);
                    },
                    child: Image.asset(
                        width: 38.w,
                        height: 41.w,
                        fit: BoxFit.fill,
                        assetPath("save_img_to_album.webp")),
                  ))
            ],
          );
        },
        onPageChanged: (int index) {
          logic.onPageChanged(index);
        },
      ),
    ));
  }

  Widget _pageItemWidget(PhotoData data) {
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
