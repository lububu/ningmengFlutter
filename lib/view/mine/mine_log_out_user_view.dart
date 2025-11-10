import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/constant/Configs.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/view/mine/mine_log_out_user_logic.dart';
import 'package:mika/view/mine/mine_log_out_user_state.dart';

import '../../net/api.dart';

/// 个人中心 注销账户
class MineLogOutUserPage extends StatelessWidget {
  MineLogOutUserPage({Key? key}) : super(key: key);

  final MineLogOutUserLogic logic = Get.put(MineLogOutUserLogic());
  final MineLogOutUserState state = Get.find<MineLogOutUserLogic>().state;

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
        child: Column(
          children: [
            MyAppBar(
              context,
              false,
              title: '注销账号',
              rightType: 2,
              paddingTop: MediaQuery.of(context).padding.top,
            ),
            Container(
              margin: const EdgeInsets.only(top: 10),
              child: Stack(
                children: [
                  Container(
                    margin: const EdgeInsets.only(left: 18, right: 18, top: 8),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, top: 30, bottom: 30),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/my_bg1.webp'),
                          fit: BoxFit.fill, // 完全填充
                        ),
                      ),
                      child: SingleChildScrollView(
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: '注销账号，将清空所有内容（包括所有权益）且无法恢复。为确保您的账号安全，请在注销前仔细阅读',
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    color: ColorUtil.color_7D565B),
                              ),
                              TextSpan(
                                text: '《注销协议》。\n\n',
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    color: ColorUtil.color_F6BD5C),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Get.toNamed(
                                      Routes.webview,
                                      parameters: {
                                        "url": Configs.LOG_OUT_URL,
                                        "title": '注销协议',
                                      },
                                    );
                                  },
                              ),
                              TextSpan(
                                text: '账号注销需处于安全状态，请确保\n',
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    color: ColorUtil.color_7D565B),
                              ),
                              TextSpan(
                                text:
                                    '1、您所申请注销的Mika账户是您依法注册并由Mika提供给您本人使用的账户。自该账户注册之日起,您使用该账户的行为需符合国家法律、法规、',
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: ColorUtil.color_6C6058),
                              ),
                              TextSpan(
                                text: '《Mika用户协议》',
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    color: ColorUtil.color_F6BD5C),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Get.toNamed(
                                      Routes.webview,
                                      parameters: {
                                        "url": Configs.USER_AGREEMENT_URL,
                                        "title": '用户协议',
                                      },
                                    );
                                  },
                              ),
                              TextSpan(
                                text:
                                    '、Mika相关规则及其他Mika公开发布的规则要求。\n2、您应确保您有权决定该账户的注销事宜,不侵犯任何第三方的合法权益,如因此引发任何投诉争议,由您自行承担责任。\n3、在您申请注销Mika账户前,您应当确保该账户处于正常状态,无进行中的投诉纠纷或处罚,并符合本协议约定的Mika账户注销条件。',
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: ColorUtil.color_6C6058),
                              ),
                              TextSpan(
                                text:
                                    '\n4、您在账户中的所有数据将被删除或匿名化处理,且无法恢复,即使您使用相同的QQ号、微信号再次注册并使用Mika,无法查询和找回注销前的相关记录。\n5、您通过Mika绑定的第三方服务的所有记录均无法找回。\n6、您注销账户的行为将视为您自愿放弃上述权益。',
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w500,
                                    color: ColorUtil.color_6C6058),
                              ),
                            ],
                          ),
                        ),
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
            ),
            Expanded(child: Container()),
            Row(
              children: [
                Expanded(child: Container()),
                GestureDetector(
                  onTap: () {
                    state.isAgree.value = !state.isAgree.value;
                  },
                  child: Obx(
                    () => Image.asset(
                      state.isAgree.value
                          ? 'assets/images/login_select_y1.webp'
                          : 'assets/images/login_select_n.webp',
                      width: 30.w,
                      height: 30.w,
                    ),
                  ),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '我已阅读并同意',
                        style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: ColorUtil.color_6C6058),
                      ),
                      TextSpan(
                        text: '《注销协议》',
                        style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: ColorUtil.color_F6BD5C),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Get.toNamed(
                              Routes.webview,
                              parameters: {
                                "url": Configs.LOG_OUT_URL,
                                "title": '注销协议',
                              },
                            );
                          },
                      ),
                    ],
                  ),
                ),
                Expanded(child: Container()),
              ],
            ),
            Obx(
              () => Container(
                width: 278.w,
                height: 60.h,
                margin: EdgeInsets.only(top: 5.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.h), // 圆角
                  image: DecorationImage(
                    image: AssetImage(state.btnTime.value < 1
                        ? 'assets/images/jc_yes.webp'
                        : 'assets/images/jc_not.webp'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: TextButton(
                  onLongPress: () {
                    if (!Api.TEST_ENV) {
                      return;
                    }
                    //再弹个确认弹窗
                    showPublicDizzyDialog(
                        context, '遇到问题可能有比注销更好的解决方法，尝试联系客服吧!', '确认注销', '我再想想',
                        () {
                      logic.logoff();
                    }, () {});
                  },
                  onPressed: () {
                    if ((state.btnTime.value > 1)) {
                      return;
                    }
                    if (state.isAgree.value == false) {
                      MyToastUtil.showFormalToast('请勾选“我已阅读并同意《注销协议》”');
                      return;
                    }

                    //再弹个确认弹窗
                    showPublicDizzyDialog(
                        context, '遇到问题可能有比注销更好的解决方法，尝试联系客服吧!', '确认注销', '我再想想',
                        () {
                      logic.logoff();
                    }, () {});

                    //执行注销操作
                  },
                  child: Text(
                    state.btnTime.value < 1
                        ? '继续注销'
                        : "${state.btnTime.value}s 继续注销",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: state.btnTime.value < 1
                          ? ColorUtil.color_7D565B
                          : ColorUtil.color_7D565B,
                    ),
                  ),
                ),
              ),
            ),
            Container(height: 40.h),
          ],
        ),
      ),
    );
  }
}
