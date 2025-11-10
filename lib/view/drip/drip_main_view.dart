import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/main.dart';

import '../../constant/ColorUtil.dart';
import 'drip_main_logic.dart';
import 'drip_main_state.dart';

class DripMainPage extends StatelessWidget {
  DripMainPage({super.key});

  final DripMainLogic logic = Get.put(DripMainLogic());
  final DripMainState state = Get.find<DripMainLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: ColorUtil.color_F9F7F5,
          image: DecorationImage(
            image: AssetImage('assets/images/gird_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Obx(
          () => Container(
            padding: EdgeInsets.only(top: state.statusBarHeight.value),
            decoration: BoxDecoration(
              //第二层背景图
              image: DecorationImage(
                image: AssetImage(state.albumList.value.length > 1
                    ? 'assets/images/drip_other_bg_img.png'
                    : 'assets/images/drip_main_bg_img.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Stack(
              children: [
                Container(
                  padding: EdgeInsets.only(top: 8.h, bottom: 44.h),
                  child: Column(
                    children: [
                      _topWidget(),
                      Expanded(
                        child: Center(child: _pageWidget()),
                      ),
                      _bottomWidget(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _topWidget() {
    return Container(
      padding: EdgeInsets.only(left: 10.w, right: 16.w),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: logic.onBackClick,
              child: Container(
                color: Colors.transparent,
                padding: const EdgeInsets.only(left: 6, top: 6, bottom: 6 ,right: 70),
                child: Image.asset('assets/images/appbar_back.png'),
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Text(
              'Mika相册',
              style: TextStyle(color: ColorUtil.color_54342F, fontSize: 16.sp),
            ),
          ),
          Align(
              alignment: Alignment.centerRight,
              child: Obx(
                () => Text(
                 ( globalStoreData.mProperty.value?.isVip() == true)?
                  '${state.totalCount}张/10000张\n(月卡权益)' : "${state.totalCount}张/2000张",
                  style:
                      TextStyle(color: ColorUtil.color_54342F, fontSize: 12.sp),
                ),
              )),
        ],
      ),
    );
  }

  Widget _bottomWidget() {
    return GestureDetector(
      onTap: logic.onCreateClick,
      child: Container(
        height: 54.h,
        width: 300.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28.h),
          image: const DecorationImage(
            image: AssetImage('assets/images/commemorate_btn_y.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Center(
          child: Text(
            '+ 新建相册',
            style: TextStyle(
              color: ColorUtil.color_7C565B,
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  Widget _pageWidget() {
    return Obx(
      () => SizedBox(
        height: state.pageHeight.value,
        child: PageView.builder(
          itemBuilder: (context, index) => Obx(() => _buildPageItem(index)),
          itemCount: state.albumList.length,
          controller: logic.pageController,
        ),
      ),
    );
  }

  Widget _buildPageItem(int index) {
    Matrix4 matrix4 = Matrix4.identity();
    final currPageValue = state.currPageValue.value;
    final scaleFactor = logic.scaleFactor;
    final pageHeight = state.pageHeight.value;
    if (index == currPageValue.floor()) {
      //当前的item
      var currScale = 1 - (currPageValue - index) * (1 - scaleFactor);
      var currTrans = pageHeight * (1 - currScale) / 2;
      matrix4 = Matrix4.diagonal3Values(1.0, currScale, 1.0)
        ..setTranslationRaw(0.0, currTrans, 0.0);
    } else if (index == currPageValue.floor() + 1) {
      //右边的item
      var currScale =
          scaleFactor + (currPageValue - index + 1) * (1 - scaleFactor);
      var currTrans = pageHeight * (1 - currScale) / 2;
      matrix4 = Matrix4.diagonal3Values(1.0, currScale, 1.0)
        ..setTranslationRaw(0.0, currTrans, 0.0);
    } else if (index == currPageValue.floor() - 1) {
      //左边
      var currScale = 1 - (currPageValue - index) * (1 - scaleFactor);
      var currTrans = pageHeight * (1 - currScale) / 2;
      matrix4 = Matrix4.diagonal3Values(1.0, currScale, 1.0)
        ..setTranslationRaw(0.0, currTrans, 0.0);
    } else {
      //其他，不在屏幕显示的item
      matrix4 = Matrix4.diagonal3Values(1.0, scaleFactor, 1.0)
        ..setTranslationRaw(0.0, pageHeight * (1 - scaleFactor) / 2, 0.0);
    }

    return Transform(
      transform: matrix4,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        child: _temWidget(index),
      ),
    );
  }

  Widget _temWidget(int index) {
    final data = state.albumList[index];
    return GestureDetector(
      onTap: () => logic.onDetailClick(data),
      child: Container(
        decoration: const BoxDecoration(
          // color: ColorUtil.color_fefcfd,
          image: DecorationImage(
            image: AssetImage('assets/images/drip_item_bg_img.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Container(
          padding: EdgeInsets.only(bottom: 14.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(left: 25.w, top: 20.h, right: 24.w),
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(16.w)),
                    child: data.cover?.isNotEmpty == true
                        // ? Image.network(
                        //     data.cover ?? '',
                        //     width: 234.w,
                        //     fit: BoxFit.cover,
                        //   )
                        ? CachedNetworkImage(
                            imageUrl: data.cover ?? '',
                            width: 234.w,
                            fit: BoxFit.cover,
                          )
                        : Image.asset(
                            'assets/images/drip_create_cover_img1.png',
                            width: 234.w,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
              ),
              SizedBox(height: 15.h),
              Container(
                padding: EdgeInsets.only(
                  left: 25.w,
                ),
                child: Text(
                  data.name ?? 'Mika相册',
                  style: TextStyle(
                    color: ColorUtil.color_7C565B,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              // SizedBox(height: 6.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.only(
                      left: 25.w,
                    ),
                    child: Text(
                      '${data.count ?? 0}张',
                      style: TextStyle(
                        color: ColorUtil.color_908585,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  GestureDetector(
                    onTap: () => logic.onEditClick(index),
                    child: Container(
                      color: Colors.transparent,
                      padding: EdgeInsets.only(right: 14.w),
                      child:
                          Image.asset('assets/images/drip_item_edit_img.png'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
