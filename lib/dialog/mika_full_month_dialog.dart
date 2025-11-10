import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../app.dart';
import '../bean/mika_festivals_bean.dart';
import '../constant/ColorUtil.dart';
import '../event/home_refresh_event.dart';
import '../main.dart';
import '../route/Routes.dart';
import '../user/user_center.dart';
import '../utils/utils.dart';

Future<dynamic> showMikaFullMonthDialog(Function onCallback) {
  return showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  PopScope(
                      canPop: false,
                      child: MikaFullMonthDialog(onCallback: onCallback,))
                ],
              ),
            ),
          ),
        );
      });
}

/// Mika满月弹窗（第一次提醒）
class MikaFullMonthDialog extends StatefulWidget {

  Function onCallback;

  MikaFullMonthDialog(
      {required this.onCallback, Key? key,})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _MikaFullMonthDialogState();
  }
}

class _MikaFullMonthDialogState extends State<MikaFullMonthDialog> {

  final UserManager userCenter = Get.find<UserManager>();

  late MikaFestivalItem mikaFestivalItem;

  /// 状态栏高度
  var statusBarHeight = 0.0;

  @override
  void initState() {
    super.initState();
    statusBarHeight = MediaQuery.of(Get.context!).padding.top;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: double.infinity,
          height: 402.h,
          padding: EdgeInsets.only(top: 168.h),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image:
              AssetImage('assets/images/full_month_dialog_bg.webp'),
              fit: BoxFit.fill, // 完全填充
            ),
          ),
          child: Column(
            children: [
              Text(
                '${replaceName('{mika_name}')}  满月纪念',
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: "jnbbhFont",
                  color: ColorUtil.color_815C60
                ),
              ),
              SizedBox(height: 12.h,),
              Text(
                '宇宙无敌超级好的${replaceName('{user_name}，\n看过来~看过来呀看过来~我有一个秘密，\n藏在纸飞机里了，要收听的话扣1哦')}',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 12.sp,
                    fontFamily: "jcytFont",
                    color: ColorUtil.color_7E585C,
                    height: 1.6
                ),
              )
            ],
          ),
        ),
        GestureDetector(
          child: Container(
            width: 238.w,
            height: 52.h,
            alignment: Alignment.center,
            margin: EdgeInsets.only(top: 12.h, bottom: 12.h),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image:
                AssetImage('assets/images/full_month_dialog_btn.webp'),
                fit: BoxFit.fill, // 完全填充
              ),
            ),
            child: Text(
              '111111111',
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorUtil.color_7E585C
              ),
            ),
          ),
          onTap: (){
            Get.back();
            widget.onCallback();
          },
        )
      ],
    );
  }
}
