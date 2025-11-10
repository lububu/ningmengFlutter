import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../constant/ColorUtil.dart';
import 'drip_upload_logic.dart';
import 'drip_upload_state.dart';

class DripUploadPage extends StatelessWidget {
  DripUploadPage({super.key});

  final DripUploadLogic logic = Get.put(DripUploadLogic());
  final DripUploadState state = Get.find<DripUploadLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        padding: EdgeInsets.only(top: state.statusBarHeight.value),
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: ColorUtil.color_F9F7F5,
          image: DecorationImage(
            image: AssetImage('assets/images/gird_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(top: 8.h, bottom: 44.h),
          child: Column(
            children: [
              _topWidget(),
              SizedBox(height: 20.h),
              Expanded(child: _photoListWidget()),
              SizedBox(height: 10.h),
              _bottomWidget(context)
            ],
          ),
        ),
      ),
    );
  }

  Widget _topWidget() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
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
              "上传相册",
              style: TextStyle(
                color: ColorUtil.color_54342F,
                fontSize: 16.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _photoListWidget() {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 17.w),
          child: Container(
            height: 40.h,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image:
                    AssetImage('assets/images/drip_upload_top_time_bg_img.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Center(
              child: Text(
                '上传后会按照拍摄时间排序',
                style: TextStyle(
                  color: ColorUtil.color_AE898B,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 14.h),
        Expanded(
          child: Obx(
            () => ListView.builder(
              padding: EdgeInsets.zero,
              scrollDirection: Axis.vertical,
              itemCount: state.photoList.length,
              itemBuilder: (context, index) {
                return _photoItemWidget(context, index);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _photoItemWidget(BuildContext context, int index) {
    return Padding(
      padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 14.h),
      child: Container(
        height: 108.h,
        decoration: const BoxDecoration(
          color: ColorUtil.color_F9F7F5,
          image: DecorationImage(
            image: AssetImage('assets/images/drip_upload_top_item_bg_img.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.h),
                child: Image.file(
                  File(state.photoList[index].path),
                  width: 76.w,
                  height: 76.h,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 8.h),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => logic.onDateTimeClick(index),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            '拍摄时间：',
                            style: TextStyle(
                              color: ColorUtil.color_C4ACAD,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              DateFormat('yyyy-MM-dd')
                                  .format(state.photoList[index].createTime),
                              style: TextStyle(
                                color: ColorUtil.color_7C565B,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Image.asset(
                              'assets/images/drip_detail_arrow_img.png'),
                        ],
                      ),
                    ),
                    SizedBox(height: 18.h),
                    GestureDetector(
                      onTap: () => logic.onNoteClick(index),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            '随笔：',
                            style: TextStyle(
                              color: ColorUtil.color_C4ACAD,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              state.photoList[index].note.isEmpty
                                  ? '来为你们的快乐留下记录吧'
                                  : state.photoList[index].note,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: state.photoList[index].note.isEmpty
                                    ? ColorUtil.color_C4ACAD
                                    : ColorUtil.color_7C565B,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Image.asset(
                              'assets/images/drip_detail_arrow_img.png'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bottomWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: logic.onCheckClick,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _checkWidget(),
              SizedBox(width: 8.w),
              Text(
                '将拍摄时间统一成今天',
                style: TextStyle(
                  color: ColorUtil.color_908585,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        GestureDetector(
          onTap: logic.onUploadClick,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 37.w),
            child: Container(
              height: 54.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28.h),
                image: const DecorationImage(
                  image: AssetImage('assets/images/commemorate_btn_y.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Center(
                child: Text(
                  '上传',
                  style: TextStyle(
                    color: ColorUtil.color_7C565B,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _checkWidget() {
    return Obx(
      () => Image.asset(
        state.changeToToday.value
            ? 'assets/images/drip_detail_check_btn2.png'
            : 'assets/images/drip_detail_check_btn1.png',
      ),
    );
  }
}
