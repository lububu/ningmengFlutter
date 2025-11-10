import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/constant/Configs.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/view/mine/mine_permission_privacy_logic.dart';
import 'package:mika/view/mine/mine_permission_privacy_state.dart';

import '../../constant/ColorUtil.dart';
import '../../dialog/public_dialog.dart';
import 'mine_widget/MineHomeItemWidget.dart';

/// 个人中心 权限与隐私设置
class MinePermissionPage extends StatelessWidget {
  MinePermissionPage({Key? key}) : super(key: key);

  final MinePermissionsLogic logic = Get.put(MinePermissionsLogic());
  final MinePermissionsState state = Get.find<MinePermissionsLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.topCenter,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/gird_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Stack(
          // alignment: Alignment.center,
          children: [
            ListView(
              children: [
                Container(
                  alignment: Alignment.topCenter,
                  margin: const EdgeInsets.only(top: 40),
                  height: 8.h,
                ),
                Stack(
                  children: [
                    Container(
                      margin:
                          const EdgeInsets.only(left: 18, right: 18, top: 12),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/my_bg1.webp'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        child: Column(
                          children: [
                            Column(
                              children: [
                                Visibility(
                                  visible: !state.isIOS.value,
                                  child: Column(
                                    children: [
                                      GestureDetector(
                                        child: MinePermissionPrivacyWidget(
                                          iconImgPath:
                                              'assets/images/mine_permission_privacy_item_permission_set_img.webp',
                                          titleStr: '权限设置',
                                          arrowImgPath:
                                              'assets/images/mine_home_item_arrow_right_img.webp',
                                          isBottomLine: true,
                                        ),
                                        onTap: () {
                                          Get.toNamed(Routes.minePermissionP);
                                        },
                                      ),
                                      Image.asset(
                                        'assets/images/my_h.webp',
                                        width: 285.w,
                                        height: 1.h,
                                        fit: BoxFit.fill,
                                      )
                                    ],
                                  ),
                                ),
                                /*Image.asset(
                                  'assets/images/my_h.png',
                                  width: 285.w,
                                  height: 1.h,
                                  fit: BoxFit.fill,
                                )*/
                              ],
                            ),
                            /*GestureDetector(
                              child: MinePermissionPrivacyWidget(
                                iconImgPath:
                                    'assets/images/mine_permission_privacy_item_seek_permission_img.png',
                                titleStr: '查看《应用权限说明》',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.png',
                                isBottomLine: true,
                              ),
                              onTap: () {
                                Get.toNamed(Routes.webview, parameters: {
                                  "url": Configs.APPLICATION_PERMISSION_URL,
                                  "title": '应用权限说明',
                                });
                              },
                            ),*/
                            /*Image.asset(
                              'assets/images/my_h.png',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: MinePermissionPrivacyWidget(
                                iconImgPath:
                                    'assets/images/mine_permission_privacy_item_shared_list_img.png',
                                titleStr: '查看《第三方共享信息清单》',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.png',
                                isBottomLine: true,
                              ),
                              onTap: () {
                                Get.toNamed(Routes.webview, parameters: {
                                  "url": Configs.THREE_SHARING_LIST_URL,
                                  "title": '第三方共享清单',
                                });
                              },
                            ),*/
                            /*Image.asset(
                              'assets/images/my_h.png',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: MinePermissionPrivacyWidget(
                                iconImgPath:
                                    'assets/images/mine_permission_privacy_item_shared_sdk_img.png',
                                titleStr: '查看《第三方SDK目录》',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.png',
                                isBottomLine: true,
                              ),
                              onTap: () {
                                Get.toNamed(Routes.webview, parameters: {
                                  "url": Configs.THREE_SDK_LIST_URL,
                                  "title": '第三方SDK目录',
                                });
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.png',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),*/
                            GestureDetector(
                              child: MinePermissionPrivacyWidget(
                                iconImgPath:
                                    'assets/images/mine_permission_privacy_item_user_p_img.webp',
                                titleStr: '查看《用户服务协议》',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.webp',
                                isBottomLine: true,
                              ),
                              onTap: () {
                                Get.toNamed(Routes.webview, parameters: {
                                  "url": Configs.USER_AGREEMENT_URL,
                                  "title": '用户服务协议',
                                });
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: MinePermissionPrivacyWidget(
                                iconImgPath:
                                    'assets/images/mine_permission_privacy_item_privacy_img.webp',
                                titleStr: '查看《隐私政策》',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.webp',
                                isBottomLine: false,
                              ),
                              onTap: () {
                                Get.toNamed(Routes.webview, parameters: {
                                  "url": Configs.PRIVACY_POLICY_URL,
                                  "title": '隐私政策',
                                });
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: MinePermissionPrivacyWidget(
                                iconImgPath:
                                    'assets/images/mine_permission_privacy_item_underage.webp',
                                titleStr: '查看《未成年人使用说明》',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.webp',
                                isBottomLine: true,
                              ),
                              onTap: () {
                                Get.toNamed(Routes.webview, parameters: {
                                  "url": Configs.UNDERAGE_URL,
                                  "title": '未成年人使用说明',
                                });
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: MinePermissionPrivacyWidget(
                                iconImgPath:
                                    'assets/images/mine_permission_privacy_item_underage1.webp',
                                titleStr: '查看《未成年人隐私保护规则》',
                                arrowImgPath:
                                    'assets/images/mine_home_item_arrow_right_img.webp',
                                isBottomLine: true,
                              ),
                              onTap: () {
                                Get.toNamed(Routes.webview, parameters: {
                                  "url": Configs.UNDERAGE_PRIVACY_PROTECT_URL,
                                  "title": '未成年人隐私保护规则',
                                });
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),
                            Container(
                              color: Colors.transparent,
                              padding:
                                  const EdgeInsets.only(top: 24, bottom: 24),
                              child: Stack(
                                children: [
                                  Row(
                                    spacing: 5.w,
                                    children: [
                                      // 使用传入的 titleStr 显示标题
                                      Row(
                                        children: [
                                          Text(
                                            '个性化推荐',
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              color: ColorUtil.color_845D5B,
                                            ),
                                          ),
                                          GestureDetector(
                                            child: Container(
                                              padding: const EdgeInsets.all(4),
                                              color: Colors.transparent,
                                              child: Image.asset(
                                                'assets/images/recommend_explain.webp',
                                                width: 16.w,
                                                height: 16.w,
                                              ),
                                            ),
                                            onTap: () {
                                              showRecommendDialog(context);
                                            },
                                          )
                                        ],
                                      ),
                                      Expanded(child: Container()), // 占位
                                      GestureDetector(
                                        child: Obx(() => Image.asset(
                                              state.isRecommend.value == true
                                                  ? 'assets/images/mine_music_y.webp'
                                                  : 'assets/images/mine_music_n.webp',
                                              width: 40.w,
                                              height: 22.h,
                                              fit: BoxFit.fill,
                                            )),
                                        onTap: () {
                                          logic.changeRecommend();
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 12,
                      child: Image.asset(
                        'assets/images/pz.webp',
                        fit: BoxFit.fill,
                        width: 41.w,
                        height: 36.w,
                      ),
                    )
                  ],
                ),
              ],
            ),
            MyAppBar(
              context,
              false,
              title: '权限和隐私设置',
              rightType: 2,
              paddingTop: MediaQuery.of(context).padding.top,
            ),
          ],
        ),
      ),
    );
  }
}

class MinePermissionPrivacyWidget extends StatelessWidget {
  // 构造函数接受传入的参数
  final String iconImgPath;
  final String titleStr;
  final String arrowImgPath;
  final bool isBottomLine;

  // 构造函数
  MinePermissionPrivacyWidget({
    Key? key,
    required this.iconImgPath,
    required this.titleStr,
    required this.arrowImgPath,
    required this.isBottomLine,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, bottom: 24),
      color: Colors.transparent,
      child: Row(
        spacing: 8.w,
        children: [
          // 使用传入的 iconImgPath 来加载图片
          Image.asset(
            iconImgPath,
            width: 24.w,
            height: 24.w,
          ),
          // 使用传入的 titleStr 显示标题
          Text(
            titleStr,
            style: TextStyle(
              fontSize: 14.sp,
              color: ColorUtil.color_845D5B,
            ),
          ),

          Expanded(child: Container()), // 占位

          // 使用传入的 arrowImgPath 来加载箭头图片
          Image.asset(
            arrowImgPath,
            width: 16.w,
            height: 16.w,
          ),
        ],
      ),
    );
  }
}
