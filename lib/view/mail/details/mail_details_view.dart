import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/widget/appbar/my_appbar.dart';
import 'mail_details_logic.dart';
import 'mail_details_state.dart';

/// 信件详情页
class MailDetailsPage extends StatelessWidget {
  MailDetailsPage({Key? key}) : super(key: key);

  final MailDetailsLogic logic = Get.put(MailDetailsLogic());
  final MailDetailsState state = Get.find<MailDetailsLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildBg(),
          _buildBgImg(),
          MyAppBar(
            context,
            false,
            title: 'Mika的来信',
            rightType: 2,
            paddingTop: MediaQuery.of(context).padding.top,
            bgColor: Colors.transparent,
          ),
          _buildContext(context)
        ],
      ),
    );
  }

  /// 背景图
  Widget _buildBg() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/gird_bg.webp'),
          fit: BoxFit.fill,
        ),
      ),
    );
  }

  /// 背景层叠图片
  Widget _buildBgImg() {
    return Positioned(
      right: 0,
      top: 30,
      child: Image.asset(
        'assets/images/mail_img1.png',
        opacity: const AlwaysStoppedAnimation(0.5),
        width: 194.w,
        height: 125.h,
        fit: BoxFit.fill,
      ),
    );
  }

  /// 中间内容
  Widget _buildContext(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 32,
      bottom: 0,
      child: Container(
        width: 374.w,
        margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top - 8),
        padding: const EdgeInsets.only(left: 40, right: 36, top: 66),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/mail_details_img.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(left: 8),
                      child: Text(
                        '可爱的${logic.userCenter.user?.name}：',
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: ColorUtil.color_7C565B,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                    SizedBox(height: 15.h,),
                    Container(
                      constraints: BoxConstraints(maxHeight: 340.h),
                      child: WebViewWidget(controller: state.webViewController),
                    ),
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Mika',
                            style: TextStyle(
                                fontSize: 16.sp,
                                color: ColorUtil.color_7C565B,
                                fontWeight: FontWeight.w700),
                          ),
                          SizedBox(height: 10.h,),
                          Text(
                            state.date.value,
                            style: TextStyle(
                                fontSize: 16.sp,
                                color: ColorUtil.color_7C565B,
                                fontWeight: FontWeight.w700),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
