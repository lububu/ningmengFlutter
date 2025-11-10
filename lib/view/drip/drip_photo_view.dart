import 'package:cached_network_image/cached_network_image.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mika/bean/album_detail_bean.dart';

import '../../constant/ColorUtil.dart';
import 'drip_photo_logic.dart';
import 'drip_photo_state.dart';

class DripPhotoPage extends StatelessWidget {
  DripPhotoPage({super.key});

  final DripPhotoLogic logic = Get.put(DripPhotoLogic());
  final DripPhotoState state = Get.find<DripPhotoLogic>().state;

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
            // SizedBox(height: 26.h),
            _pagerWidget(),
          ],
        ),
      ),
    );
  }

  Widget _topWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 10.w, right: 10.w, top: 8.h),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: logic.onBackClick,
              child: Container(
                color: Colors.transparent,
                padding: EdgeInsets.all(6.w),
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
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () => logic.onEditClick(),
              child: Container(
                color: Colors.transparent,
                padding: EdgeInsets.all(6.w),
                child: Image.asset('assets/images/drip_photo_edit_btn.png'),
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
        () => PageView.builder(
          controller: PageController(
            initialPage: state.curIndex.value,
            keepPage: true,
          ),
          physics: state.isZoomed.value
              ? const NeverScrollableScrollPhysics() // 放大时禁用页面滑动
              : const PageScrollPhysics(), // 正常状态允许页面滑动
          itemCount: state.photoList.length,
          onPageChanged: (index) {
            state.curIndex.value = index;
          },
          itemBuilder: (context, index) => SizedBox(
            width: MediaQuery.of(Get.context!).size.width,
            child: _pageItemWidget(index),
          ),
        ),
      ),
    );
  }

  Widget _pageItemWidget(int index) {
    final data = state.photoList[index];
    final TransformationController _transformationController =
        TransformationController();

    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          left: 0,
          right: 0,
          child: InteractiveViewer(
            transformationController: _transformationController,
            minScale: 1.0,
            maxScale: 3.0,
            onInteractionUpdate: (details) {
              final Matrix4 transform = _transformationController.value;
              // 获取当前缩放比例
              final scale = transform.getMaxScaleOnAxis();

              // 获取水平偏移量
              final dx = transform.getTranslation().x;

              // 获取视图宽度
              final viewWidth = MediaQuery.of(Get.context!).size.width;

              // 计算最大可滑动距离
              final maxDx = (viewWidth * (scale - 1)) / 2;

              // 判断是否到达边界
              if (scale > 1.0) {
                state.isZoomed.value = true;
                // 只有在到达边界时才允许切换页面
                if (dx >= maxDx || dx <= -maxDx) {
                  // state.isZoomed.value = false;
                }
              } else {
                state.isZoomed.value = false;
              }
            },
            child: CachedNetworkImage(
              imageUrl: data.image ?? '',
              fit: BoxFit.fitWidth,
            ),
          ),
        ),
        _pageBottomWidget(data)
      ],
    );
  }

  Widget _pageBottomWidget(AlbumDetailItemBean data) {
    final time =
        DateFormat('yyyy-MM-dd HH:mm:ss').parse(data.create_time ?? '');
    final day = DateFormat('dd').format(time);
    final year = DateFormat('yyyy年MM月').format(time);
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        height: 200.h,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.transparent, Colors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Container(
              height: 78.h,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(50),
                borderRadius: BorderRadius.all(Radius.circular(16.h)),
                // boxShadow: const [
                //   BoxShadow(
                //     color: ColorUtil.color_1A000000,
                //     offset: Offset(0, 0),
                //     blurRadius: 3,
                //     spreadRadius: 1,
                //   ),
                // ],
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          day,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 22.sp,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Padding(
                          padding: EdgeInsets.only(top: 4.h),
                          child: Text(
                            year,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Visibility(
                      visible: data.note?.isNotEmpty ?? false == true,
                      child: Text(
                        data.note ?? '',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
