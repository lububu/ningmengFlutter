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

Future<dynamic> showMikaFullWeekDialog(MikaFestivalItem mikaFestivalItem) {
  return showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      useRootNavigator: true,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  PopScope(
                      canPop: true,
                      child: MikaFullWeekDialog(mikaFestivalItem:mikaFestivalItem))
                ],
              ),
            ),
          ),
        );
      });
}

/// Mika满周弹窗
class MikaFullWeekDialog extends StatefulWidget {

  MikaFestivalItem mikaFestivalItem;

  MikaFullWeekDialog(
      {required this.mikaFestivalItem, Key? key,})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _MikaFullWeekDialogState();
  }
}

class _MikaFullWeekDialogState extends State<MikaFullWeekDialog> {

  final UserManager userCenter = Get.find<UserManager>();

  late StreamSubscription<FullWeekCompleteEvent> subscription;

  late MikaFestivalItem mikaFestivalItem;

  /// 状态栏高度
  var statusBarHeight = 0.0;

  @override
  void initState() {
    super.initState();
    statusBarHeight = MediaQuery.of(Get.context!).padding.top;
    mikaFestivalItem = widget.mikaFestivalItem;
    subscription = App.eventBus.on<FullWeekCompleteEvent>().listen((event) {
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
          height: 344.h,
          padding: EdgeInsets.only(top: 60.h),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image:
              AssetImage('assets/images/full_week_dialog_bg.webp'),
              fit: BoxFit.fill, // 完全填充
            ),
          ),
          child: Column(
            children: [
              Text(
                '${replaceName('{mika_name}')}  满周纪念',
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: "jnbbhFont",
                  color: ColorUtil.color_815C60
                ),
              ),
              SizedBox(height: 12.h,),
              Text(
                '今天是个特别的日子\n${globalStoreData.mikaNickName}'
                    '${replaceName('和{together_name}已经\n相遇7天啦')}\n'
                    '${globalStoreData.mikaNickName}给你们准备了惊喜，\n要去看看吗？',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 12.sp,
                    fontFamily: "jcytFont",
                    color: ColorUtil.color_7E585C,
                  height: 1.6
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 27.h),
          child: Row(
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
                          AssetImage('assets/images/full_week_dialog_left_btn.webp'),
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
                          AssetImage('assets/images/full_week_dialog_right_btn.webp'),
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
                  Get.toNamed(Routes.alreadyWeekMusicPage, arguments: {"mikaFestivalItem": mikaFestivalItem});
                },
              )
            ],
          ),
        )
      ],
    );
  }
}
