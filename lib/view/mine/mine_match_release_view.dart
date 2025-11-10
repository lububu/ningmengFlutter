import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/bean/break_off_info.dart';
import 'package:mika/bean/other_info.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/mine/mine_match_release_logic.dart';
import 'package:mika/view/mine/mine_match_release_state.dart';
import 'package:mika/view/mine/mine_widget/MineReleaseLogoutDlalog.dart';

import '../../net/api.dart';

/// 个人中心 解除匹配
class MineMatchReleasePage extends StatelessWidget {
  MineMatchReleasePage({Key? key}) : super(key: key);

  final MineMatchReleaseLogic logic = Get.put(MineMatchReleaseLogic());
  final MineMatchReleaseState state = Get.find<MineMatchReleaseLogic>().state;

  final userCenter = Get.find<UserManager>();

  @override
  Widget build(BuildContext context) {
    state.oldUser = userCenter.user;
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
          alignment: Alignment.topCenter,
          children: [
            Container(
              height: 60.w,
              margin: EdgeInsets.only(top: state.statusBarHeight.value),
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  GestureDetector(
                    child: UnconstrainedBox(
                      child: Container(
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.all(5.w),
                        margin: EdgeInsets.only(left: 10.w),
                        child: Image.asset(
                          'assets/images/back_img.webp',
                          width: 26.w,
                          height: 26.w,
                        ),
                      ),
                    ),
                    onTap: () {
                      Get.back();
                    },
                  ),
                  Center(
                    child: Text(
                      '解除匹配',
                      style: TextStyle(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_7C565B,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            _buildContent(),
            Align(
              alignment: Alignment.bottomCenter,
              child: _buildInput(context),
            )
          ],
        ),
      ),
    );
  }

  _buildContent() {
    return GestureDetector(
      onTap: () {
        logic.focusNode.unfocus();
      },
      child: Container(
        margin: EdgeInsets.only(
            left: 18.w, right: 18.w, top: state.statusBarHeight.value + 60.w),
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 300.w),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/my_bg1.webp'),
                fit: BoxFit.fill, // 完全填充
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 20.w,
                ),
                _buildSubTitle("您好，解除匹配前，请先阅读以下内容:"),
                SizedBox(
                  height: 20.w,
                ),
                _buildSubTitle("1.小鱼干、钻石、家具："),
                RichText(
                  text: TextSpan(children: [
                    _buildConteWord("①为两人的共同财产，两人解绑后"),
                    _buildConteWord("不做保留", color: const Color(0xffF6BD5C)),
                    _buildConteWord("。"),
                  ]),
                ),
                RichText(
                  text: TextSpan(children: [
                    _buildConteWord("②两人解绑后，再次绑定，选择"),
                    _buildConteWord("恢复数据", color: const Color(0xffF6BD5C)),
                    _buildConteWord("则可以恢复小鱼干、钻石、家具。"),
                  ]),
                ),
                SizedBox(
                  height: 20.w,
                ),
                _buildSubTitle("2.单人/双人月卡权益、图纸、道具等："),
                RichText(
                  text: TextSpan(children: [
                    _buildConteWord("①单人月卡权益、图纸、道具等为"),
                    _buildConteWord("兑换权益方单人财产",
                        color: const Color(0xffF6BD5C)),
                    _buildConteWord("，两人解绑后保留在兑换权益方。"),
                  ]),
                ),
                RichText(
                  text: TextSpan(children: [
                    _buildConteWord("②双人月卡权益，为"),
                    _buildConteWord("兑换权益方单人财产",
                        color: const Color(0xffF6BD5C)),
                    _buildConteWord("。月卡时效内解绑后，兑换权益方再次绑定任意一方，则继承月卡剩余时效。"),
                  ]),
                ),
                SizedBox(
                  height: 20.w,
                ),
                _buildSubTitle("3.记录数据："),
                RichText(
                  text: TextSpan(children: [
                    _buildConteWord("①解除绑定后，数据将"),
                    _buildConteWord("全部清空", color: const Color(0xffF6BD5C)),
                    _buildConteWord("。"),
                  ]),
                ),
                RichText(
                  text: TextSpan(children: [
                    _buildConteWord("②两人解绑后，再次绑定，选择"),
                    _buildConteWord("恢复数据", color: const Color(0xffF6BD5C)),
                    _buildConteWord("则可以恢复记录数据。"),
                  ]),
                ),
                RichText(
                  text: TextSpan(children: [
                    _buildConteWord(" ③两人解绑后，重新绑定第三方，将以"),
                    _buildConteWord("全新的账号", color: const Color(0xffF6BD5C)),
                    _buildConteWord("重新开始。"),
                  ]),
                ),
                SizedBox(
                  height: 20.w,
                ),
                _buildSubTitle("4.注销账号："),
                RichText(
                  text: TextSpan(children: [
                    _buildConteWord("解绑后，注销账号，将"),
                    _buildConteWord("清空所有内容", color: const Color(0xffF6BD5C)),
                    _buildConteWord("（包括所有权益）且"),
                    _buildConteWord("无法恢复", color: const Color(0xffF6BD5C)),
                    _buildConteWord("。"),
                  ]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _buildSubTitle(String title) {
    return Text(
      title,
      style: TextStyle(
          fontSize: 14.sp,
          color: ColorUtil.color_7D565B,
          fontWeight: FontWeight.w600),
    );
  }

  _buildConteWord(String content, {Color? color}) {
    return TextSpan(
        text: content,
        style:
            TextStyle(fontSize: 12.sp, color: color ?? ColorUtil.color_6C6058));
  }

  _buildInput(BuildContext context) {
    return Container(
        width: 375.w,
        decoration: const BoxDecoration(
            image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage('assets/images/dialog_bottom_bg_with_shadow.webp'),
        )),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 44.w,
            ),
            Text(
              '为保障你的权益，请在输入框中输入以下声明：',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: ColorUtil.color_7D565B,
              ),
            ),
            SizedBox(
              height: 10.w,
            ),
            Text(
              '“我已阅读上文并确认解除匹配”',
              style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorUtil.color_F6BD5C),
            ),
            SizedBox(
              height: 15.w,
            ),
            Container(
              height: 68.w,
              width: 312.w,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                image: AssetImage('assets/images/release_input_bg.webp'),
              )),
              child: TextField(
                maxLines: 1,
                focusNode: logic.focusNode,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xff88582A),
                  fontFamily: FontFamily.jcytFont,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: '点击输入文字',
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.white,
                    fontFamily: FontFamily.jcytFont,
                    fontWeight: FontWeight.w700,
                  ),
                  border: const OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                ),
                cursorColor: ColorUtil.color_7D565B,
                onChanged: (text) {
                  // print('输入的内容: $text'); // 输入框内容发生变化时的回调
                  state.inputText.value = text;
                },
              ),
            ),
            SizedBox(
              height: 15.w,
            ),
            Obx(
              () => Container(
                height: 56.h,
                width: 301.w,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/jc_not.webp'),
                    fit: BoxFit.fill,
                  ),
                  /*color: state.inputText.value == '我已阅读上文并确认解除匹配'
                          ? const Color(0xff050102)
                          : const Color(0xff050102).withAlpha(12),*/
                ),
                child: TextButton(
                  onLongPress: () {
                    if (!Api.TEST_ENV && !kDebugMode) {
                      return;
                    }
                    showPublicDizzyDialog(context, '确定要解除匹配吗？', '解除匹配', '我再想想',
                        () {
                      logic.unBindMika(() {
                        state.inputText.value = "";
                        final oldUser = state.oldUser!;
                        final data = BreakOffInfo(oldUser.mika!, oldUser,
                            OtherInfo.fromJson(oldUser.other_user!.toJson()));
                        showLogoutDialog(data, isMe: true).then((v) {
                          Get.until((a) => (a.settings?.name == Routes.home));
                        });
                      });
                    }, () {});
                  },
                  onPressed: () {
                    if (state.inputText.value != '我已阅读上文并确认解除匹配') {
                      MyToastUtil.showFormalToast('请输入我已阅读上文并确认解除匹配');
                      return;
                    }
                    showPublicDizzyDialog(context, '确定要解除匹配吗？', '解除匹配', '我再想想',
                        () {
                      logic.unBindMika(() {
                        state.inputText.value = "";
                        final oldUser = state.oldUser!;
                        final data = BreakOffInfo(
                            oldUser.mika!
                              ..last_day = Jiffy.now()
                                  .format(pattern: "yyyy-MM-dd HH:mm:ss"),
                            oldUser,
                            OtherInfo.fromJson(oldUser.other_user!.toJson()));
                        showLogoutDialog(data, isMe: true).then((v) {
                          Get.until((a) => (a.settings?.name == Routes.home));
                        });
                      });
                    }, () {});
                  },
                  child: Text(
                    "确认解除匹配",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: state.inputText.value == '我已阅读上文并确认解除匹配'
                            ? const Color(0xff7C565B)
                            : const Color(0x807c565b)),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 40.w,
            ),
          ],
        ));
  }
}
