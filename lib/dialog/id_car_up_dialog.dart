import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/datetime_picker/date_format.dart';
import '../bean/level_up_bean.dart';
import '../constant/ColorUtil.dart';
import '../message/message_manager.dart';
import '../net/api.dart';
import '../user/user_center.dart';
import '../utils/utils.dart';
import 'information_input_name_dialog.dart';
import 'nickname_save_dialog.dart';

Future<dynamic> showIdCarUpDialog(String meName, String otherName, String mikaName) {
  return showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  PopScope(canPop: true, child: IdCarUpDialog(meName: meName, otherName: otherName, mikaName: mikaName))
                ],
              ),
            ),
          ),
        );
      });
}

/// 身份证户籍更名弹窗
class IdCarUpDialog extends StatefulWidget {
  var meName = '';
  var otherName = '';
  var mikaName = '';

  IdCarUpDialog({Key? key, required this.meName, required this.otherName, required this.mikaName})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _IdCarUpDialogState();
  }
}

class _IdCarUpDialogState extends State<IdCarUpDialog> {

  // 叫自己名称
  var toMeName = '';
  // 叫对方名称
  var toOtherName = '';
  // 叫mika名称
  var mikaName = '';
  // 是否发生更改
  var isUp = false;

  @override
  void initState() {
    super.initState();
    toMeName = widget.meName;
    toOtherName = widget.otherName;
    mikaName = widget.mikaName;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(left: 18, right: 18),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                width: 339.w,
                height: 516.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/login_bg1_new2.webp'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Container(
                  margin: EdgeInsets.only(top: 155.h),
                  child: Column(
                    children: [
                      Text(
                        '想让本Mika叫你什么呢？',
                        style: TextStyle(
                            fontSize: 14.sp,
                            color: ColorUtil.color_7D565B,
                            fontWeight: FontWeight.w700),
                      ),
                      GestureDetector(
                        child: Container(
                          width: 288.w,
                          height: 48.h,
                          margin: const EdgeInsets.only(top: 16),
                          padding: const EdgeInsets.only(left: 15, right: 15),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/zl_item_bg.webp'),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 16.w,
                              ),
                              Text(
                                toMeName,
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w700,
                                    color: ColorUtil.color_7D565B),
                              ),
                              Image.asset(
                                'assets/images/mine_home_item_arrow_right_img.webp',
                                width: 16.w,
                                height: 16.w,
                              )
                            ],
                          ),
                        ),
                        onTap: () {
                          showDialog(
                              context: Get.context!,
                              barrierDismissible: true,
                              builder: (_) {
                                return Scaffold(
                                  backgroundColor: Colors.transparent,
                                  body: Center(
                                    child: SingleChildScrollView(
                                      child: InformationInputNameDialog(
                                        defaultName: toMeName == "-" ? "" : toMeName,
                                        hintText: 'Mika对你的称呼',
                                        onConfirm: (value) {
                                          setState(() {
                                            toMeName = value;
                                            isUp = true;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                );
                              });
                        },
                      ),
                      SizedBox(
                        height: 36.h,
                      ),
                      Text(
                        '想让本Mika叫Ta什么呢？',
                        style: TextStyle(
                            fontSize: 14.sp,
                            color: ColorUtil.color_7D565B,
                            fontWeight: FontWeight.w700),
                      ),
                      GestureDetector(
                        child: Container(
                          width: 288.w,
                          height: 48.h,
                          margin: const EdgeInsets.only(top: 16),
                          padding: const EdgeInsets.only(left: 15, right: 15),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/zl_item_bg.webp'),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 16.w,
                              ),
                              Text(
                                toOtherName,
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w700,
                                    color: ColorUtil.color_7D565B),
                              ),
                              Image.asset(
                                'assets/images/mine_home_item_arrow_right_img.webp',
                                width: 16.w,
                                height: 16.w,
                              )
                            ],
                          ),
                        ),
                        onTap: () {
                          showDialog(
                              context: Get.context!,
                              barrierDismissible: true,
                              builder: (_) {
                                return Scaffold(
                                  backgroundColor: Colors.transparent,
                                  body: Center(
                                    child: SingleChildScrollView(
                                      child: InformationInputNameDialog(
                                        defaultName: toOtherName == "-" ? "" : toOtherName,
                                        hintText: 'Mika对Ta的称呼',
                                        onConfirm: (value) {
                                          setState(() {
                                            toOtherName = value;
                                            isUp = true;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                );
                              });
                        },
                      ),
                      SizedBox(
                        height: 36.h,
                      ),
                      Text(
                        '想给本mika起什么名字呢？',
                        style: TextStyle(
                            fontSize: 14.sp,
                            color: ColorUtil.color_7D565B,
                            fontWeight: FontWeight.w700),
                      ),
                      GestureDetector(
                        child: Container(
                          width: 288.w,
                          height: 48.h,
                          margin: const EdgeInsets.only(top: 16),
                          padding: const EdgeInsets.only(left: 15, right: 15),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/zl_item_bg.webp'),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 16.w,
                              ),
                              Text(
                                mikaName,
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w700,
                                    color: ColorUtil.color_7D565B),
                              ),
                              Image.asset(
                                'assets/images/mine_home_item_arrow_right_img.webp',
                                width: 16.w,
                                height: 16.w,
                              )
                            ],
                          ),
                        ),
                        onTap: () {
                          showDialog(
                              context: Get.context!,
                              barrierDismissible: true,
                              builder: (_) {
                                return Scaffold(
                                  backgroundColor: Colors.transparent,
                                  body: Center(
                                    child: SingleChildScrollView(
                                      child: InformationInputNameDialog(
                                        defaultName: mikaName == "-" ? "" : mikaName,
                                        hintText: '对Mika的称呼',
                                        onConfirm: (value) {
                                          setState(() {
                                            mikaName = value;
                                            isUp = true;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                );
                              });
                        },
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 50.h,
          ),
          GestureDetector(
            child: Container(
              width: 300.w,
              height: 54.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(!isUp
                      ? 'assets/images/jc_not.webp'
                      : 'assets/images/button_bg_yellow.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Text(
                "就酱吧",
                style: TextStyle(
                    fontSize: 16.sp,
                    color: !isUp
                        ? ColorUtil.color_507C565B
                        : ColorUtil.color_7C565B,
                    fontFamily: FontFamily.jcytFont,
                    fontWeight: FontWeight.w700),
              ),
            ),
            onTap: () {
              if (isUp) {
                showNickNameSaveDialog(toMeName, toOtherName, mikaName, (value){
                  if(value == 'up'){
                    Get.back();
                    MyToastUtil.showFormalToast('修改成功辣');
                  }
                });
              }
            },
          ),
          SizedBox(
            height: 12.h,
          ),
          GestureDetector(
            child: Image.asset(
              'assets/images/login_dialog_one_close.webp',
              fit: BoxFit.fill,
              width: 35.w,
              height: 35.w,
            ),
            onTap: () {
              Get.back();
            },
          )
        ],
      ),
    );
  }
}
