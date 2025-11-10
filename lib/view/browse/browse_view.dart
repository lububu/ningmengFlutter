import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../constant/ColorUtil.dart';
import '../../core/widget/appbar/my_appbar.dart';
import '../../dialog/privacy_again_dialog.dart';
import '../../route/Routes.dart';
import 'browse_logic.dart';
import 'browse_state.dart';

/// 浏览页
class BrowsePage extends StatelessWidget {
  BrowsePage({Key? key}) : super(key: key);

  final BrowseLogic logic = Get.put(BrowseLogic());
  final BrowseState state = Get.find<BrowseLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.topCenter,
        color: ColorUtil.color_f8f6f4,
        child: Stack(
          children: [
            SingleChildScrollView(
              child: AbsorbPointer(
                absorbing: true, // 阻止下层元素响应事件
                child: Column(
                  children: [
                    Container(
                        width: double.infinity,
                        padding: const EdgeInsets.only(left: 14, right: 14),
                        color: ColorUtil.color_f8f6f4,
                        child: GestureDetector(
                          child: Image.asset(
                            'assets/images/browse_img.webp',
                            fit: BoxFit.fill,
                          ),
                          onTap: () {
                            showDialog(
                                context: Get.context!,
                                barrierColor: ColorUtil.color_70A0A0A0,
                                barrierDismissible: false,
                                builder: (BuildContext context) {
                                  return PopScope(
                                    canPop: false,
                                    child: PrivacyDgainDialog(
                                      onCancel: () {
                                        Get.back();
                                        Get.offNamed(Routes.transition);
                                      },
                                      onConfirm: () {
                                        Get.back();
                                        logic.agreePrivacy();
                                      },
                                    ),
                                  );
                                });
                          },
                        )),
                    Container(
                        width: double.infinity,
                        padding: const EdgeInsets.only(left: 14, right: 14),
                        color: ColorUtil.color_f8f6f4,
                        child: GestureDetector(
                          child: Image.asset(
                            'assets/images/browse_img2.webp',
                            fit: BoxFit.fill,
                          ),
                          onTap: () {
                            showDialog(
                                context: Get.context!,
                                barrierColor: ColorUtil.color_70A0A0A0,
                                barrierDismissible: false,
                                builder: (BuildContext context) {
                                  return PopScope(
                                    canPop: false,
                                    child: PrivacyDgainDialog(
                                      onCancel: () {
                                        Get.back();
                                        Get.offNamed(Routes.transition);
                                      },
                                      onConfirm: () {
                                        Get.back();
                                        logic.agreePrivacy();
                                      },
                                    ),
                                  );
                                });
                          },
                        ))
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 30,
              left: 0,
              right: 0,
              child: GestureDetector(
                child: Column(
                  children: [
                    Container(
                      width: 276.w,
                      height: 54.h,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/time_img2.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Text(
                        '进入全功能模式',
                        style: TextStyle(
                            color: ColorUtil.color_7C565B,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700),
                      ),
                    )
                  ],
                ),
                onTap: () {
                  showDialog(
                      context: Get.context!,
                      barrierColor: ColorUtil.color_70A0A0A0,
                      barrierDismissible: false,
                      builder: (BuildContext context) {
                        return PopScope(
                          canPop: false,
                          child: PrivacyDgainDialog(
                            onCancel: () {
                              Get.back();
                              Get.offNamed(Routes.transition);
                            },
                            onConfirm: () {
                              Get.back();
                              logic.agreePrivacy();
                            },
                          ),
                        );
                      });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
