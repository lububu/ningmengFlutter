import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/main.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/user/user_center.dart';

import '../../../../constant/ColorUtil.dart';

///阅后即焚二次确认弹窗
class DestroyWhenReadOpenConfirm extends Dialog {
  bool isOpen;

  DestroyWhenReadOpenConfirm({
    required this.isOpen,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: PopScope(
          child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.only(left: 34, right: 34),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 54, bottom: 40),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                        'assets/images/contact_burn_confirm_bg.webp'),
                    fit: BoxFit.fill, // 完全填充
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      isOpen ? "确认关闭自动清理吗？" : "确认开启自动清理吗？",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          decoration: TextDecoration.none,
                          fontSize: 18.sp,
                          color: const Color(0xff845D5B),
                          fontWeight: FontWeight.w700,
                          fontFamily: 'jcytFont',
                          height: 1),
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    if (!isOpen)
                      Text(
                        "开启后，互相查看对方新消息后即\n删除相关记录呦",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          decoration: TextDecoration.none,
                          fontSize: 14.sp,
                          color: const Color(0xff845D5B),
                          fontWeight: FontWeight.w500,
                          fontFamily: 'jcytFont',
                        ),
                      ),
                    SizedBox(
                      height: 24.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          child: Container(
                            width: 110.w,
                            height: 44.h,
                            margin: const EdgeInsets.only(right: 15),
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    'assets/images/login_dialog_one_left_btn.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              isOpen ? "取消关闭" : "取消开启",
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: ColorUtil.color_7D565B,
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                          onTap: () {
                            Get.back();
                          },
                        ),
                        GestureDetector(
                          child: Container(
                            width: 110.w,
                            height: 44.h,
                            margin: const EdgeInsets.only(left: 15),
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    'assets/images/login_dialog_one_right_btn.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              isOpen ? "确认关闭" : "月卡开启",
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: ColorUtil.color_7D565B,
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                          onTap: () {
                            final autoDestroyTime = Get.find<UserManager>()
                                    .user
                                    ?.mika
                                    ?.auto_destroy_time ??
                                0;
                            final isVip =
                                globalStoreData.mProperty.value?.isVip() ==
                                    true;
                            if (!isVip && autoDestroyTime == 0) {
                              Get.toNamed(Routes.fishStore,
                                  preventDuplicates: false,
                                  arguments: {"index": 3});
                              return;
                            }
                            Get.back(result: true);
                          },
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 18.h,
            ),
            GestureDetector(
              child: Container(
                width: 80.w,
                alignment: Alignment.center,
                color: Colors.transparent,
                padding: const EdgeInsets.only(bottom: 10),
                child: Image.asset(
                  'assets/images/login_dialog_one_close.webp',
                  width: 35.w,
                  height: 35.w,
                  fit: BoxFit.fill,
                ),
              ),
              onTap: () {
                Get.back();
              },
            )
          ],
        ),
      )),
    );
  }
}
