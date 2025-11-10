import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/view/mine/mine_account_security_logic.dart';
import 'package:mika/view/mine/mine_account_security_state.dart';
import 'package:mika/route/Routes.dart';

import '../../constant/ColorUtil.dart';

/// 个人中心 账号安全
class MineAccountSecurityPage extends StatelessWidget {
  MineAccountSecurityPage({Key? key}) : super(key: key);

  final MineAccountSecurityLogic logic = Get.put(MineAccountSecurityLogic());
  final MineAccountSecurityState state =
      Get.find<MineAccountSecurityLogic>().state;
  final userCenter = Get.find<UserManager>();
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
                            Visibility(
                              visible: userCenter.user?.other_user != null,
                              child: GestureDetector(
                                child: Container(
                                  padding: const EdgeInsets.only(
                                      top: 24, bottom: 24),
                                  child: MineAccountSecurityItemWidget(
                                    titleStr: '解除匹配',
                                    desStr: '',
                                    arrowImgPath:
                                        'assets/images/mine_home_item_arrow_right_img.webp',
                                  ),
                                ),
                                onTap: () {
                                  Get.toNamed(Routes.mineMatchReleasePage);
                                },
                              ),
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: Container(
                                padding:
                                    const EdgeInsets.only(top: 24, bottom: 24),
                                child: MineAccountSecurityItemWidget(
                                  titleStr: '退出登陆',
                                  desStr:
                                      '${userCenter.user?.loginTypeStr ?? '微信登录'}：${userCenter.user?.name ?? ''}',
                                  arrowImgPath:
                                      'assets/images/mine_home_item_arrow_right_img.webp',
                                ),
                              ),
                              onTap: () {
                                //再弹个确认弹窗
                                showPublicDizzyDialog(
                                    context, '确定退出登录吗？', '退出登录', '取消', () {
                                  userCenter.logOut();
                                }, () {});
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: Container(
                                padding:
                                    const EdgeInsets.only(top: 24, bottom: 24),
                                child: MineAccountSecurityItemWidget(
                                  titleStr: '注销账号',
                                  desStr: '',
                                  arrowImgPath:
                                      'assets/images/mine_home_item_arrow_right_img.webp',
                                ),
                              ),
                              onTap: () {
                                Get.toNamed(Routes.mineLogOutUser);
                              },
                            ),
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
              title: '账号安全',
              rightType: 2,
              paddingTop: MediaQuery.of(context).padding.top,
            ),
          ],
        ),
      ),
    );
  }
}

class MineAccountSecurityItemWidget extends StatelessWidget {
  // 构造函数接受传入的参数
  final String titleStr;
  final String desStr;
  final String arrowImgPath;

  // 构造函数
  MineAccountSecurityItemWidget({
    Key? key,
    required this.titleStr,
    required this.desStr,
    required this.arrowImgPath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Stack(
        children: [
          Row(
            spacing: 5.w,
            children: [
              // 使用传入的 titleStr 显示标题
              Text(
                titleStr,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: ColorUtil.color_845D5B,
                ),
              ),

              Expanded(child: Container()), // 占位

              Text(
                desStr,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: ColorUtil.color_845D5B,
                ),
              ),

              // 使用传入的 arrowImgPath 来加载箭头图片
              Image.asset(
                arrowImgPath,
                width: 16.w,
                height: 16.h,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
