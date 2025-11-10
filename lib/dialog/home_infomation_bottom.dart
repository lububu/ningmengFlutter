import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:oktoast/oktoast.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

import '../app.dart';
import '../bean/user_bean.dart';
import '../constant/ColorUtil.dart';
import '../core/utils/date_util.dart';
import '../event/home_refresh_event.dart';
import '../net/api.dart';
import '../route/Routes.dart';
import '../user/user_center.dart';
import '../utils/utils.dart';
import 'information_date_bottom.dart';
import 'information_constellation_bottom.dart';
import 'information_input_name_dialog.dart';
import 'information_sex_bottom.dart';

/// 首页闺蜜证编辑弹窗
class HomeInfomationBottom extends StatefulWidget {
  Function onCancel;
  Function onConfirm;

  HomeInfomationBottom(
      {required this.onCancel, required this.onConfirm, Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _HomeInfomationBottom();
  }
}

class _HomeInfomationBottom extends State<HomeInfomationBottom> {
  /// 昵称
  var name = '';

  /// 性别
  var sex = '';

  /// 生日
  var birthday = '';

  /// 星座
  var constellation = '';

  /// 领证日期
  var receive = '';

  /// 是否修改了资料
  var isUpInformation = false;

  final userCenter = Get.find<UserManager>();

  @override
  void initState() {
    super.initState();
    name = userCenter.user?.name ?? '';
    sex = userCenter.user?.gender ?? '';
    birthday = userCenter.user?.birthday ?? '';
    constellation = userCenter.user?.constellation ?? '';
    receive = userCenter.user?.mika?.start_time ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 724.h,
          decoration: BoxDecoration(
            color: ColorUtil.color_FEF4F9,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(MediaQuery.of(context).size.width),
              topRight: Radius.circular(MediaQuery.of(context).size.width),
            ),
          ),
          child: Column(
            children: [
              SizedBox(
                height: 40.h,
              ),
              Image.asset(
                'assets/images/information_top_img.png',
              ),
              SizedBox(
                height: 40.h,
              ),
              Container(
                width: 60.w,
                height: 60.h,
                padding: const EdgeInsets.all(2),
                child: userCenter.user?.isHeadNot() == true
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                  child: Image.network(
                    userCenter.user?.head ?? '',
                    width: 38.w,
                    height: 38.w,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, error, ss) {
                      return Image.asset(
                        userCenter.user?.defaultHead() ?? assetPath("default_head_1.webp"),
                        width: 38.w,
                        height: 38.w,
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                      )
                    : Container(
                        width: 60.w,
                        height: 60.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          image: const DecorationImage(
                            image: AssetImage(
                                'assets/images/information_logo.png'),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
              ),
              nameWidget(),
              sexWidget(),
              birthdayWidget(),
              constellationWidget(),
              receiveWidget(),
              GestureDetector(
                child: Container(
                  width: double.infinity,
                  height: 59.h,
                  decoration: BoxDecoration(
                    color: !isUpInformation
                        ? ColorUtil.color_20050102
                        : ColorUtil.color_050102,
                    borderRadius: const BorderRadius.all(Radius.circular(59)),
                  ),
                  margin: const EdgeInsets.only(left: 48, right: 48, top: 40),
                  alignment: Alignment.center,
                  child: Text(
                    '确认修改',
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white),
                  ),
                ),
                onTap: () {
                  if (isUpInformation) {
                    saveInformation();
                  }
                },
              )
            ],
          ),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: GestureDetector(
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
              child: Image.asset(
                'assets/images/information_dialog_close.png',
              ),
            ),
            behavior: HitTestBehavior.opaque,
            onTap: () {
              Get.back();
              widget.onCancel();
            },
          ),
        )
      ],
    );
  }

  /// 昵称
  Widget nameWidget() {
    return GestureDetector(
      child: Container(
        height: 52.h,
        margin: const EdgeInsets.only(top: 20, left: 34, right: 34),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/login_btn_bg.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Row(
          children: [
            SizedBox(width: 8.w),
            Image.asset(
              'assets/images/information_name.webp',
              width: 24.w,
              height: 24.w,
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '昵称',
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_54342F),
                  ),
                  Row(
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: ColorUtil.color_675A52),
                      ),
                      SizedBox(width: 4.w),
                      Image.asset(
                        'assets/images/information_right_img.webp',
                        width: 7.w,
                        height: 12.w,
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(width: 8.w),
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
                    defaultName: name,
                    onConfirm: (value) {
                      if (name != value) {
                        setState(() {
                          name = value;
                          isUpInformation = true;
                        });
                      }
                    },
                  )),
                ),
              );
            });
      },
    );
  }

  /// 性别
  Widget sexWidget() {
    return GestureDetector(
      child: Container(
        height: 52.h,
        margin: const EdgeInsets.only(top: 20, left: 34, right: 34),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/login_btn_bg.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Row(
          children: [
            SizedBox(width: 8.w),
            Image.asset(
              'assets/images/information_sex.webp',
              width: 24.w,
              height: 24.w,
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '性别',
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_54342F),
                  ),
                  Row(
                    children: [
                      Text(
                        sex,
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: ColorUtil.color_675A52),
                      ),
                      SizedBox(width: 4.w),
                      Image.asset(
                        'assets/images/information_right_img.webp',
                        width: 7.w,
                        height: 12.w,
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(width: 8.w),
          ],
        ),
      ),
      onTap: () {
        Get.bottomSheet(
            enableDrag: false,
            backgroundColor: ColorUtil.color_FEF4F9,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),
            PopScope(
              canPop: false,
              child: InformationSexBottom(
                defaultSex: sex,
                onCancel: () {},
                onConfirm: (value) {
                  if (sex != value) {
                    setState(() {
                      sex = value;
                      isUpInformation = true;
                    });
                  }
                },
              ),
            ));
      },
    );
  }

  /// 生日
  Widget birthdayWidget() {
    return GestureDetector(
      child: Container(
        height: 52.h,
        margin: const EdgeInsets.only(top: 20, left: 34, right: 34),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/login_btn_bg.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Row(
          children: [
            SizedBox(width: 8.w),
            Image.asset(
              'assets/images/information_birthday.webp',
              width: 24.w,
              height: 24.w,
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '生日',
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_54342F),
                  ),
                  Row(
                    children: [
                      Text(
                        birthday,
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: ColorUtil.color_675A52),
                      ),
                      SizedBox(width: 4.w),
                      Image.asset(
                        'assets/images/information_right_img.webp',
                        width: 7.w,
                        height: 12.w,
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(width: 8.w),
          ],
        ),
      ),
      onTap: () {
        Get.bottomSheet(
            enableDrag: false,
            backgroundColor: ColorUtil.color_FEF4F9,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),
            PopScope(
              canPop: false,
              child: InformationDateBottom(
                defaultSelectYear:
                    birthday.isEmpty ? '2008' : birthday.substring(0, 4),
                defaultSelectMonth:
                    birthday.isEmpty ? '01' : birthday.substring(5, 7),
                defaultSelectDay:
                    birthday.isEmpty ? '01' : birthday.substring(8, 10),
                onCancel: () {},
                onConfirm: (value) {
                  if (birthday != value) {
                    setState(() {
                      birthday = value;
                      constellation = DateUtil.setConstellation(birthday);
                      isUpInformation = true;
                    });
                  }
                },
              ),
            ));
      },
    );
  }

  /// 星座
  Widget constellationWidget() {
    return GestureDetector(
      child: Container(
        height: 52.h,
        margin: const EdgeInsets.only(top: 20, left: 34, right: 34),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/login_btn_bg.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Row(
          children: [
            SizedBox(width: 8.w),
            Image.asset(
              'assets/images/information_constellation.webp',
              width: 24.w,
              height: 24.w,
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '星座',
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_54342F),
                  ),
                  Row(
                    children: [
                      Text(
                        constellation,
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: ColorUtil.color_675A52),
                      ),
                      SizedBox(width: 4.w),
                      Image.asset(
                        'assets/images/information_right_img.webp',
                        width: 7.w,
                        height: 12.w,
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(width: 8.w),
          ],
        ),
      ),
      onTap: () {
        Get.bottomSheet(
            enableDrag: false,
            backgroundColor: ColorUtil.color_FEF4F9,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),
            PopScope(
              canPop: false,
              child: InformationConstellationBottom(
                defaultConstellation:
                    constellation.isEmpty ? '水瓶座' : constellation,
                onCancel: () {},
                onConfirm: (value) {
                  if (constellation != value) {
                    setState(() {
                      constellation = value;
                      isUpInformation = true;
                    });
                  }
                },
              ),
            ));
      },
    );
  }

  /// 领证日期
  Widget receiveWidget() {
    return GestureDetector(
      child: Container(
        height: 52.h,
        margin: const EdgeInsets.only(top: 20, left: 34, right: 34),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/login_btn_bg.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Row(
          children: [
            SizedBox(width: 8.w),
            Image.asset(
              'assets/images/information_receive.png',
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '领证日期',
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_54342F),
                  ),
                  Row(
                    children: [
                      Text(
                        receive.substring(0, 10),
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: ColorUtil.color_675A52),
                      ),
                      SizedBox(width: 4.w),
                      Image.asset(
                        'assets/images/information_right_img.webp',
                        width: 7.w,
                        height: 12.w,
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(width: 8.w),
          ],
        ),
      ),
      onTap: () {
        Get.bottomSheet(
            enableDrag: false,
            backgroundColor: ColorUtil.color_FEF4F9,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),
            PopScope(
              canPop: false,
              child: InformationDateBottom(
                defaultSelectYear:
                    receive.isEmpty ? '2008' : receive.substring(0, 4),
                defaultSelectMonth:
                    receive.isEmpty ? '01' : receive.substring(5, 7),
                defaultSelectDay:
                    receive.isEmpty ? '01' : receive.substring(8, 10),
                onCancel: () {},
                onConfirm: (value) {
                  if (receive != value) {
                    setState(() {
                      receive = value;
                      isUpInformation = true;
                    });
                  }
                },
              ),
            ));
      },
    );
  }

  /// 修改信息
  void saveInformation() {
    Api.post((client) {
      return client.modifyMikaInfo(name, sex, userCenter.user?.head ?? '',
          birthday, constellation, receive);
    }).then((v) {
      // if (v?.status == 1) {
      MyToastUtil.showFormalToast("修改成功辣");
      userCenter.updateUserinfo();
      Future.delayed(const Duration(seconds: 1)).then((v) {
        App.eventBus.fire(HomeRefreshEvent());
        Get.back();
        widget.onConfirm();
      });
      // }
      // if (v?.status == 2) {
      //   MyToastUtil.showFormalToast('包含敏感内容${v?.keywords}，请修改一下吧');
      // }
      // if (v?.status == 3) {
      //   MyToastUtil.showFormalToast('图片违规，请修改一下吧');
      // }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
