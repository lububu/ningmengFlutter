import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/utils/text_input_limit.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';
import '../../constant/ColorUtil.dart';
import 'drip_create_logic.dart';
import 'drip_create_state.dart';

class DripCreatePage extends StatelessWidget {
  DripCreatePage({super.key});

  final DripCreateLogic logic = Get.put(DripCreateLogic());
  final DripCreateState state = Get.find<DripCreateLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(
        child: GestureDetector(
            child: Container(
              // padding: EdgeInsets.only(top: state.statusBarHeight.value),
              width: state.screenWidth.value,
              height: state.screenHeight.value,
              decoration: const BoxDecoration(
                color: ColorUtil.color_F9F7F5,
                image: DecorationImage(
                  image: AssetImage('assets/images/gird_bg.webp'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Container(
                decoration: const BoxDecoration(
                  //第二层背景图
                  image: DecorationImage(
                    image: AssetImage('assets/images/drip_other_bg_img.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                padding: EdgeInsets.only(
                  top: state.statusBarHeight.value + 8.h,
                  bottom: 44.h,
                  left: 16.w,
                  right: 16.w,
                ),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: logic.onBackClick,
                        child: Container(
                          color: Colors.transparent,
                          padding: EdgeInsets.only(
                            top: 6.h,
                            right: 6.w,
                            bottom: 6.h,
                          ),
                          child: Image.asset('assets/images/appbar_back.png'),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    _infoWidget(),
                    SizedBox(height: 30.h),
                    _nameWidget(),
                    SizedBox(height: 20.h),
                    _coverWidget(),
                    Obx(() => state.selectIndex.value == 0
                        ? const SizedBox()
                        : _selectImgWidget(context)),
                    const Spacer(),
                    _bottomWidget(),
                  ],
                ),
              ),
            ),
            onTap: () {
              logic.focusNode.unfocus();
            }),
      ),
    );
  }

  Widget _infoWidget() {
    return Container(
      width: 195.w,
      height: 281.h,
      decoration: const BoxDecoration(
        // color: ColorUtil.color_fefcfd,
        image: DecorationImage(
          image: AssetImage('assets/images/drip_item_bg_img.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(14.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => Expanded(
                  child: state.selectIndex.value == 1
                      ? _fixedCoverWidget()
                      : _newCoverWidget()),
            ),
            SizedBox(height: 10.h),
            Obx(
              () => Text(
                state.albumName.value,
                style: TextStyle(
                  color: ColorUtil.color_7C565B,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              '${state.photoCount}张',
              style: TextStyle(
                color: ColorUtil.color_908585,
                fontSize: 10.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _newCoverWidget() {
    return Container(
      decoration: BoxDecoration(
        color: ColorUtil.color_FFF4F2,
        borderRadius: BorderRadius.all(
          Radius.circular(10.h),
        ),
      ),
      child: Obx(
        () => state.newCoverPath.value.isEmpty
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/drip_create_cover_img.png',
                      width: 30,
                      fit: BoxFit.fitWidth,
                    ),
                    SizedBox(height: 18.h),
                    Text(
                      '快来上传照片吧',
                      style: TextStyle(
                        color: ColorUtil.color_54342F,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              )
            : ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(12.w)),
                child: Image.network(
                  state.newCoverPath.value,
                  width: 167.w,
                  height: 206.h,
                  fit: BoxFit.cover,
                ),
              ),
      ),
    );
  }

  Widget _fixedCoverWidget() {
    return SizedBox(
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(12.w)),
        child: Obx(
          () => state.coverIndex.value == 0
              ? logic.isNetImage()
                  ? Image.network(
                      state.photoPath.value,
                      width: 167.w,
                      height: 206.h,
                      fit: BoxFit.cover,
                    )
                  : Image.file(
                      File(state.photoPath.value),
                      width: 167.w,
                      height: 206.h,
                      fit: BoxFit.cover,
                    )
              : Image.asset(
                  logic.coverList[state.coverIndex.value - 1],
                  width: 167.w,
                  height: 206.h,
                  fit: BoxFit.cover,
                ),
        ),
      ),
    );
  }

  Widget _nameWidget() {
    return ShakeAnimationWidget(
      ///抖动控制器
      shakeAnimationController: logic.shakeController,

      ///微旋转的抖动
      shakeAnimationType: ShakeAnimationType.LeftRightShake,

      ///设置不开启抖动
      isForward: false,

      ///默认为 0 无限执行
      shakeCount: 1,

      ///抖动的幅度 取值范围为[0,1]
      shakeRange: 0.2,
      child: Container(
        height: 48.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: const DecorationImage(
            image: AssetImage('assets/images/dariy_add_title_bg_img.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset('assets/images/drip_create_name_img.png'),
              SizedBox(width: 6.w),
              Text(
                '相册名称',
                style: TextStyle(
                  color: ColorUtil.color_7C565B,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: 200.w,
                child: TextField(
                  focusNode: logic.focusNode,
                  controller: logic.controller,
                  cursorColor: ColorUtil.color_FEBF47,
                  textAlign: TextAlign.right,
                  decoration: InputDecoration(
                    counterText: '',
                    border: InputBorder.none,
                    hintText: '1-10字',
                    hintStyle: TextStyle(
                      color: ColorUtil.color_C4ACAD,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  inputFormatters: <TextInputFormatter>[
                    LengthFormatter(10),
                    FilteringTextInputFormatter.singleLineFormatter
                  ],
                  style: TextStyle(
                    color: ColorUtil.color_7C565B,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                  onChanged: (input) {
                    state.isEdit.value = true;
                    logic.onInputChange(input);
                  },
                ),
              ),
              SizedBox(width: 5.w),
              Image.asset('assets/images/drip_create_arrow_img.png'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _coverWidget() {
    return Container(
      height: 48.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(
          image: AssetImage('assets/images/dariy_add_title_bg_img.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/images/drip_create_cover_img.png'),
            SizedBox(width: 6.w),
            Text(
              '相册封面',
              style: TextStyle(
                color: ColorUtil.color_7C565B,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            _selectWidget(),
          ],
        ),
      ),
    );
  }

  Widget _bottomWidget() {
    return Obx(
      () => GestureDetector(
        onTap: () => {
          if (state.isEditPage.value == false)
            {
              state.albumName.value.isEmpty
                  ? logic.shakeController.start()
                  : logic.onSaveClick()
            }
          else
            {
              if (state.isEdit.value == true)
                {
                  state.albumName.value.isEmpty
                      ? logic.shakeController.start()
                      : logic.onSaveClick()
                }
            }
        },
        child: Container(
          height: 54.h,
          width: 300.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28.h),
            image: DecorationImage(
                image: AssetImage(state.isEditPage.value
                    ? (state.isEdit.value
                        ? 'assets/images/commemorate_btn_y.png'
                        : 'assets/images/commemorate_btn_n.png')
                    : (state.albumName.value.isEmpty == false)
                        ? 'assets/images/commemorate_btn_y.png'
                        : 'assets/images/commemorate_btn_n.png'),
                fit: BoxFit.fill),
          ),
          child: Center(
            child: Text(
              '保存',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: (state.isEditPage.value == true
                    ? (state.isEdit.value
                        ? ColorUtil.color_7C565B
                        : ColorUtil.color_7C565B.withAlpha(125))
                    : (state.albumName.value.isEmpty == false)
                        ? ColorUtil.color_7C565B
                        : ColorUtil.color_7C565B.withAlpha(125)),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _selectWidget() {
    return Obx(
      () => Container(
        width: 120.w,
        height: 24.h,
        decoration: BoxDecoration(
          color: const Color(0xffE1D7C7),
          borderRadius: BorderRadius.all(Radius.circular(7.h)),
        ),
        child: state.selectIndex.value == 0 ? _leftWidget() : _rightWidget(),
      ),
    );
  }

  Widget _leftWidget() {
    return Row(
      children: [
        Container(
          width: 60.w,
          height: 24.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(7.h)),
            border: Border.all(
              color: const Color(0xffE1D7C7),
              width: 1,
            ),
          ),
          child: Center(
            child: Text(
              '最新照片',
              style: TextStyle(
                color: ColorUtil.color_54342F,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: () => {
            state.isEdit.value = true,
            state.selectIndex.value = 1,
          },
          child: SizedBox(
            width: 60.w,
            height: 24.h,
            child: Center(
              child: Text(
                '固定封面',
                style: TextStyle(
                  color: ColorUtil.color_FEFCFD,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _rightWidget() {
    return Row(
      children: [
        GestureDetector(
          onTap: () => {
            state.isEdit.value = true,
            state.selectIndex.value = 0,
          },
          child: SizedBox(
            width: 60.w,
            height: 24.h,
            child: Center(
              child: Text(
                '最新照片',
                style: TextStyle(
                  color: ColorUtil.color_FEFCFD,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
        Container(
          width: 60.w,
          height: 24.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(7.h)),
            border: Border.all(
              color: const Color(0xffE1D7C7),
              width: 1.w,
            ),
          ),
          child: Center(
            child: Text(
              '固定封面',
              style: TextStyle(
                color: ColorUtil.color_54342F,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _selectImgWidget(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20.h),
        Container(
          width: double.infinity,
          height: 123.h,
          decoration: BoxDecoration(
            color: Colors.white,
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
          child: Container(
            padding: EdgeInsets.all(11.w),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal, // 设置为横向滚动
              child: Row(
                children: [
                  _imgWidget(0),
                  SizedBox(width: 4.w), // 添加间距
                  _imgWidget(1),
                  SizedBox(width: 4.w),
                  _imgWidget(2),
                  SizedBox(width: 4.w),
                  _imgWidget(3),
                  SizedBox(width: 4.w),
                  _imgWidget(4),
                  SizedBox(width: 4.w),
                  _imgWidget(5),
                  SizedBox(width: 4.w),
                  _imgWidget(6),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _imgWidget(int index) {
    if (index == 0) {
      return state.coverIndex.value == 0
          ? _customSelectWidget(index)
          : _customUnSelectWidget(index);
    }
    return state.coverIndex.value == index
        ? _normalSelectWidget(index)
        : _normalUnSelectWidget(index);
  }

  Widget _customSelectWidget(int index) {
    return GestureDetector(
      onTap: () => logic.onItemClick(index),
      child: Container(
        width: 78.w,
        height: 101.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(12.h)),
          border: Border.all(
            color: ColorUtil.color_FEBF47,
            width: 2.w,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(3.w),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(10.h)),
                child: logic.isNetImage()
                    ? CachedNetworkImage(
                        imageUrl: state.photoPath.value,
                        fit: BoxFit.cover,
                      )
                    : Image.file(
                        File(state.photoPath.value),
                        fit: BoxFit.cover,
                      ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10.h)),
                  border: Border.all(
                    color: ColorUtil.color_CEBEB9,
                    width: 1.w,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _customUnSelectWidget(int index) {
    return GestureDetector(
      onTap: () => logic.onItemClick(index),
      child: SizedBox(
        width: 78.w,
        height: 101.h,
        child: Padding(
          padding: EdgeInsets.all(5.w),
          child: state.photoPath.isEmpty
              ? _customNoImgWidget()
              : _customHasImgWidget(),
        ),
      ),
    );
  }

  Widget _customHasImgWidget() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(10.h)),
          child: logic.isNetImage()
              ? Image.network(
                  state.photoPath.value,
                  fit: BoxFit.cover,
                )
              : Image.file(
                  File(state.photoPath.value),
                  fit: BoxFit.cover,
                ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10.h)),
            border: Border.all(
              color: ColorUtil.color_CEBEB9,
              width: 1.w,
            ),
          ),
        ),
      ],
    );
  }

  Widget _customNoImgWidget() {
    return Container(
      decoration: BoxDecoration(
        color: ColorUtil.color_FFF4F2,
        borderRadius: BorderRadius.all(Radius.circular(10.h)),
        border: Border.all(
          color: ColorUtil.color_CEBEB9,
          width: 1.5.w,
        ),
      ),
      child: Center(
        child: Image.asset('assets/images/drip_create_add_img.png'),
      ),
    );
  }

  Widget _normalSelectWidget(int index) {
    return GestureDetector(
      onTap: () => logic.onItemClick(index),
      child: Container(
        width: 78.w,
        height: 101.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(12.h)),
          border: Border.all(
            color: ColorUtil.color_FEBF47,
            width: 2.w,
          ),
        ),
        child: Container(
          padding: EdgeInsets.all(3.w),
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(10.h)), // 设置圆角
            child: Image.asset(
              state.imgList[index],
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }

  Widget _normalUnSelectWidget(int index) {
    return GestureDetector(
      onTap: () => logic.onItemClick(index),
      child: SizedBox(
        width: 78.w,
        height: 101.h,
        child: Padding(
          padding: EdgeInsets.all(5.w),
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(10.h)), // 设置圆角
            child: Image.asset(
              state.imgList[index],
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
