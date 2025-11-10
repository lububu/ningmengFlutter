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

Future<dynamic> showMikaFullMonthRealDialog(MikaFestivalItem mikaFestivalItem) {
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
                      child: MikaFullMonthRealDialog(mikaFestivalItem:mikaFestivalItem))
                ],
              ),
            ),
          ),
        );
      });
}

/// Mika满月弹窗（真正）
class MikaFullMonthRealDialog extends StatefulWidget {

  MikaFestivalItem mikaFestivalItem;

  MikaFullMonthRealDialog(
      {required this.mikaFestivalItem, Key? key,})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _MikaFullMonthRealDialogState();
  }
}

class _MikaFullMonthRealDialogState extends State<MikaFullMonthRealDialog> {

  final UserManager userCenter = Get.find<UserManager>();

  late StreamSubscription<FullMonthCompleteEvent> subscription;

  late MikaFestivalItem mikaFestivalItem;

  /// 状态栏高度
  var statusBarHeight = 0.0;

  @override
  void initState() {
    super.initState();
    statusBarHeight = MediaQuery.of(Get.context!).padding.top;
    mikaFestivalItem = widget.mikaFestivalItem;
    subscription = App.eventBus.on<FullMonthCompleteEvent>().listen((event) {
      if (mounted) {
        Get.back();
      }
    });
  }

  @override
  void dispose() {
    subscription.cancel();
    super.dispose();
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
          padding: EdgeInsets.only(top: 154.h),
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
                '时光如梭~岁月似箭~\n${replaceName('{together_name}知不知道今天是什么日子呀？\n{mika_name}和{together_name}相遇三十天啦！！！\n在这个特殊的日子里{mika_name}准备了礼物\n献给特别的你们，要去看看吗？')}',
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
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              child: Stack(
                children: [
                  Container(
                    width: 134.w,
                    height: 52.h,
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: 12.h, bottom: 12.h),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image:
                        AssetImage('assets/images/full_month_dialog_left_btn.webp'),
                        fit: BoxFit.fill, // 完全填充
                      ),
                    ),
                    child: Text(
                      '下次一定',
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: ColorUtil.color_9B87A7
                      ),
                    ),
                  ),
                  Positioned(
                    left: 8.w,
                    child: Image.asset(
                      'assets/images/full_week_dialog_left_btn_img.webp',
                      width: 24.w,
                      height: 27.h,
                      fit: BoxFit.fill,
                    ),
                  )
                ],
              ),
              onTap: (){
                Get.back();
              },
            ),
            SizedBox(width: 15.w,),
            GestureDetector(
              child: Stack(
                children: [
                  Container(
                    width: 190.w,
                    height: 52.h,
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top: 12.h, bottom: 12.h),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image:
                        AssetImage('assets/images/full_month_dialog_left_btn_img.webp'),
                        fit: BoxFit.fill, // 完全填充
                      ),
                    ),
                    child: Text(
                      '马上参加',
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: ColorUtil.color_7E585C
                      ),
                    ),
                  ),
                  Positioned(
                    left: 14.w,
                    child: Image.asset(
                      'assets/images/full_week_dialog_right_btn_img1.webp',
                      width: 24.w,
                      height: 27.h,
                      fit: BoxFit.fill,
                    ),
                  ),
                  Positioned(
                    right: 0.w,
                    bottom: 0.h,
                    child: Image.asset(
                      'assets/images/full_week_dialog_right_btn_img2.webp',
                      width: 50.w,
                      height: 40.h,
                      fit: BoxFit.fill,
                    ),
                  )
                ],
              ),
              onTap: (){
                Get.toNamed(Routes.alreadyMonthMusicPage, arguments: {"mikaFestivalItem": mikaFestivalItem});
              },
            )
          ],
        )
      ],
    );
  }
}
