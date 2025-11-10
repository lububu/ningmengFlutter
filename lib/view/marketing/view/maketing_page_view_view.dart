import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../../../bean/amway_list_bean.dart';
import '../../../constant/ColorUtil.dart';
import '../../../dialog/marketing_audit_failed_dialog.dart';
import '../../../route/Routes.dart';
import 'maketing_page_view_logic.dart';
import 'maketing_page_view_state.dart';

class MaketingPageViewPage extends StatelessWidget {
  final int platformIndex;
  final AmwayItem item;
  final String platformName;

  MaketingPageViewPage(
      {Key? key,
      required this.platformIndex,
      required this.item,
      required this.platformName})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final MaketingPageViewLogic logic = Get.put(
      MaketingPageViewLogic(
          platformIndex: platformIndex,
          item: item,
          platformName: platformName),
      tag: platformName,
    );
    final MaketingPageViewState state = logic.state;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        margin: EdgeInsets.only(left: 20.w, right: 12.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 100.w,
                height: 30.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/images/markeing_label_bg.webp',
                    ),
                    fit: BoxFit.fill,
                  ),
                ),
                alignment: Alignment.center,
                padding: const EdgeInsets.only(right: 12),
                margin: const EdgeInsets.only(bottom: 12),
                child: Text(
                  '活动奖励',
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_845D5B),
                ),
              ),
              Container(
                height: 364.h,
                child: MediaQuery.removePadding(
                    context: context,
                    removeTop: true,
                    removeBottom: true,
                    child: ListView.builder(
                      itemCount: state.taskList.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          child: Stack(
                            children: [
                              Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.identity()
                                  ..scale(index % 2 == 1 ? -1.0 : 1.0, 1.0),
                                child: Container(
                                  width: double.infinity,
                                  height: 85.h,
                                  margin: const EdgeInsets.only(bottom: 8),
                                  decoration: const BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/images/markeing_item_bg.webp',
                                      ),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                width: double.infinity,
                                height: 85.h,
                                margin:
                                const EdgeInsets.only(left: 18, right: 18),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Stack(
                                        alignment: Alignment.centerLeft,
                                        children: [
                                          Image.asset(
                                              'assets/images/markeing_item_reward_bg.webp',
                                              width: 69.w,
                                              height: 45.h),
                                          Container(
                                            margin: EdgeInsets.only(top: state.taskList[index].awardType != "stone" ? 6.w : 22.w),
                                            height: 65.h,
                                            width: 48.w,
                                            alignment: Alignment.center,
                                            child: Column(
                                              children: [
                                                state.taskList[index].awardType ==
                                                    'fish'
                                                    ? Image.asset(
                                                    'assets/images/task_yg.png',
                                                    width: 42.w,
                                                    height: 42.w)
                                                    : state.taskList[index].awardType ==
                                                    'stone'
                                                    ? Image.asset(
                                                    'assets/images/fish_store_img1.webp',
                                                    width: 24.w,
                                                    height: 24.w) : Image.network(
                                                    '${state.taskList[index].furnitureImg}',
                                                    width: 42.w,
                                                    height: 42.w,
                                                fit: BoxFit.cover,),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(top: state.taskList[index].awardType != "stone" ? 28.w : 26.w),
                                            width: 48.w,
                                            alignment: Alignment.center,
                                            child: Text(
                                              '${state.taskList[index].count}',
                                              style: TextStyle(
                                                  fontSize: 10.sp,
                                                  color:
                                                  ColorUtil.color_845D5B),
                                            ),
                                          ),
                                          Positioned(
                                            left: 52.w,
                                            child: Text(
                                              '${state.taskList[index].title}',
                                              style: TextStyle(
                                                  fontSize: 13.sp,
                                                  color: ColorUtil.color_845D5B,
                                                  fontWeight: FontWeight.w700),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    Obx(() => buildMenuButton(
                                        logic.getBtnStr(index),
                                        state.taskList[index].status!,
                                        index,
                                        state
                                      /*state.item.value!.platform!,
                                    state.taskList[index].id!*/
                                    ))
                                  ],
                                ),
                              )
                            ],
                          ),
                          onTap: () {
                            logic.itemClick(
                                logic.getBtnStr(index),
                                state.taskList[index].status!,
                                index);
                          },
                        );
                      },
                    )),
              ),
              Container(
                width: 100.w,
                height: 30.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/images/markeing_label_bg.webp',
                    ),
                    fit: BoxFit.fill,
                  ),
                ),
                alignment: Alignment.center,
                padding: const EdgeInsets.only(right: 12),
                margin: const EdgeInsets.only(top: 16, bottom: 6),
                child: Text(
                  '活动规则',
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_845D5B),
                ),
              ),
              Container(
                padding: const EdgeInsets.only(right: 4, left: 4),
                margin: EdgeInsets.only(bottom: 30.h),
                child: Text(
                  '${state.item.value?.rule}',
                  style:
                  TextStyle(fontSize: 11.sp, color: ColorUtil.color_60845D5B),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 选项按钮
  /// publish：发布、publishSeven: 发布x天、follow：关注、likesome：点赞超xx
  Widget buildMenuButton(
      String type, int status, int index, MaketingPageViewState state) {
    Widget btnWidget = Container();

    /// -1：待提交、0：审核中、1：审核通过（待领取）、2：审核失败
    switch (type) {
      case "publish":
        switch (status) {
          case -1:
            btnWidget = Container(
              width: 72.w,
              height: 32.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_yellow.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '去提交',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
          case 0:
            btnWidget = Opacity(
              opacity: 0.7,
              child: Container(
                width: 72.w,
                height: 32.h,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/tacit_btn_yellow.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Text(
                  '审核中',
                  style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_7C565B),
                ),
              ),
            );
            break;
          case 1:
            btnWidget = Container(
              width: 62.w,
              height: 62.w,
              alignment: Alignment.center,
              margin: EdgeInsets.only(bottom: 4.h),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/marketing_dlq_img.webp'),
                  fit: BoxFit.fill,
                ),
              ),
            );
            break;
          case 2:
            btnWidget = Container(
              width: 72.w,
              height: 32.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_hs.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '审核失败',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
          case 3:
            btnWidget = Container(
              width: 60.w,
              height: 60.w,
              margin: EdgeInsets.only(right: 6.w),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_ylq.webp'),
                  fit: BoxFit.fill,
                ),
              ),
            );
            break;
        }
        break;
      case "publishSeven":
        switch (status) {
          case -1:
            btnWidget = Container(
              width: 72.w,
              height: 32.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_white.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '待提交',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_93ACD6),
              ),
            );
            break;
          case 0:
            btnWidget = Opacity(
              opacity: 0.7,
              child: Container(
                width: 72.w,
                height: 32.h,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/tacit_btn_yellow.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Text(
                  '审核中',
                  style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_7C565B),
                ),
              ),
            );
            break;
          case 1:
            btnWidget = Container(
              width: 62.w,
              height: 62.w,
              alignment: Alignment.center,
              margin: EdgeInsets.only(bottom: 4.h),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/marketing_dlq_img.webp'),
                  fit: BoxFit.fill,
                ),
              ),
            );
            break;
          case 2:
            btnWidget = Container(
              width: 72.w,
              height: 32.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_hs.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '审核失败',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
          case 3:
            btnWidget = Container(
              width: 60.w,
              height: 60.w,
              margin: EdgeInsets.only(right: 6.w),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_ylq.webp'),
                  fit: BoxFit.fill,
                ),
              ),
            );
            break;
        }
        break;
      case "follow":
        switch (status) {
          case -1:
            btnWidget = Container(
              width: 72.w,
              height: 32.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_yellow.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '去关注',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
          case 1:
            btnWidget = Container(
              width: 62.w,
              height: 62.w,
              alignment: Alignment.center,
              margin: EdgeInsets.only(bottom: 4.h),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/marketing_dlq_img.webp'),
                  fit: BoxFit.fill,
                ),
              ),
            );
            break;
          case 3:
            btnWidget = Container(
              width: 60.w,
              height: 60.w,
              margin: EdgeInsets.only(right: 6.w),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_ylq.webp'),
                  fit: BoxFit.fill,
                ),
              ),
            );
            break;
        }
        break;
      case "likesome":
        switch (status) {
          case -1:
            btnWidget = Container(
              width: 72.w,
              height: 32.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_yellow.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '去提交',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
          case 0:
            btnWidget = Opacity(
              opacity: 0.7,
              child: Container(
                width: 72.w,
                height: 32.h,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/tacit_btn_yellow.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Text(
                  '审核中',
                  style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_7C565B),
                ),
              ),
            );
            break;
          case 1:
            btnWidget = Container(
              width: 62.w,
              height: 62.w,
              alignment: Alignment.center,
              margin: EdgeInsets.only(bottom: 4.h),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/marketing_dlq_img.webp'),
                  fit: BoxFit.fill,
                ),
              ),
            );
            break;
          case 2:
            btnWidget = Container(
              width: 72.w,
              height: 32.h,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_hs.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                '审核失败',
                style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorUtil.color_7C565B),
              ),
            );
            break;
          case 3:
            btnWidget = Container(
              width: 60.w,
              height: 60.w,
              margin: EdgeInsets.only(right: 6.w),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/tacit_btn_ylq.webp'),
                  fit: BoxFit.fill,
                ),
              ),
            );
            break;
        }
        break;
    }
    return btnWidget;
  }
}
