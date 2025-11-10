import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/app_utils.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';
import 'package:mika/view/mine/mine_about_us_logic.dart';
import 'package:mika/view/mine/mine_about_us_state.dart';

import '../../core/constant/Configs.dart';
import '../../route/Routes.dart';

///个人中心 关于我们
class MineAboutUsPage extends StatelessWidget {
  MineAboutUsPage({Key? key}) : super(key: key);

  final MineAboutUsLogic logic = Get.put(MineAboutUsLogic());
  final MineAboutUsState state = Get.find<MineAboutUsLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
              title: '关于我们',
              rightType: 2,
              paddingTop: MediaQuery.of(context).padding.top,
            ),
            Container(
              margin: EdgeInsets.only(top: 120.h),
              child: Image.asset(
                'assets/images/appLog.webp',
                width: 101.w,
                height: 101.w,
                fit: BoxFit.fill,
              ),
            ),
            Expanded(child: Container()),
            GestureDetector(child: Text(
              '重庆好看鸭科技有限公司',
              style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: ColorUtil.color_846065),
            ),onLongPress: (){
              MyToastUtil.showFormalToast(kDebugMode ? '测试环境' : '正式环境');
              Get.toNamed(Routes.testPage);
              MyToastUtil.showFormalToast("渠道号:${AppUtils.getChannel()}  ${AppUtils.getVersionName()}  ${AppUtils.getVersion()}");
            },
            ),
            Text(
              '邮箱:hanjiarong@meizhuangji.cn',
              style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: ColorUtil.color_846065),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '渝ICP备2024037216号-2A',
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: ColorUtil.color_846065),
                ),
                GestureDetector(
                  child: Container(
                    padding: EdgeInsets.only(left: 6.w, right: 6.w, top: 4.h, bottom: 4.h),
                    color: Colors.transparent,
                    child: Image.asset(
                      'assets/images/about_right.png',
                    ),
                  ),
                  onTap: (){
                    Get.toNamed(Routes.webview, parameters: {
                      "url": Configs.ICP_URL,
                      "title": '',
                    });
                  },
                )
              ],
            ),
            Container(height: 64.h),
          ],
        ),
      ),
    );
  }
}
