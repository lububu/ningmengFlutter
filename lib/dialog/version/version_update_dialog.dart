import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/dialog/version/version_util.dart';
import 'package:plugin_ttad/plugin_ttad_platform_interface.dart';

import '../../constant/ColorUtil.dart';
import '../../core/utils/app_utils.dart';
import '../../core/utils/my_toast_util.dart';
import '../../net/api.dart';
import '../positive_review_dialog.dart';

showVersionUpdateDialog(bool isforce, String upTitle, String upContent) {
  showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: false,
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  PopScope(
                      canPop: false,
                      child: VersionUpdateDialog(
                        isforce: isforce,
                        upTitle: upTitle,
                        upContent: upContent,
                      ))
                ],
              ),
            ),
          ),
        );
      });
}

versionUp() {

  Api.post((client) {
    return client.versionUpdate();
  }).then((result) async {
    if (result != null) {
      if (result.version! > int.parse(AppUtils.getVersion())) {
        showVersionUpdateDialog(result.isForce == 1 ? true : false,
            "Mika更新强势来袭！", result.description!);
      }
    }
  }).catchError((e) {
    if (e is RequestFailException) {
      MyToastUtil.showFormalToast(e.msg);
    } else {
      MyToastUtil.showFormalToast('网络请求出错辣~');
    }
  });
}

/// 版本更新弹窗
class VersionUpdateDialog extends StatefulWidget {
  // 是否强制更新
  bool isforce;

  // 更新标题
  String upTitle;

  // 更新文案
  String upContent;

  VersionUpdateDialog(
      {required this.isforce,
      required this.upTitle,
      required this.upContent,
      Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _VersionUpdateDialogState();
  }
}

class _VersionUpdateDialogState extends State<VersionUpdateDialog> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 336.w,
          margin: const EdgeInsets.only(bottom: 32),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/version_up_bg.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            children: [
              SizedBox(
                height: 165.h,
              ),
              Container(
                margin: const EdgeInsets.only(left: 54, right: 54),
                child: Text(widget.upTitle,
                    style: TextStyle(
                        color: const Color(0xFF7C565B),
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: "jnbbhFont")),
              ),
              SizedBox(
                height: 14.h,
              ),
              Container(
                margin: const EdgeInsets.only(left: 84, right: 84),
                child: Text(widget.upContent,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF7C565B),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    )),
              ),
              GestureDetector(
                child: Container(
                  width: 182.w,
                  height: 54.h,
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(top: 23, bottom: 23),
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage(
                              "assets/images/version_up_btn_img.png"))),
                  child: const Text(
                    "立即更新",
                    style: TextStyle(
                        color: Color(0xFF7C565B),
                        fontSize: 16,
                        fontWeight: FontWeight.w700),
                  ),
                ),
                onTap: () {
                  if (Platform.isIOS) {
                    VersionUtil.launchIosAppStore();
                  } else {
                    PluginTtadPlatform.instance.launchAndroidAppStore();
                  }
                },
              )
            ],
          ),
        ),
        widget.isforce
            ? SizedBox(
                width: 30.w,
                height: 30.h,
              )
            : GestureDetector(
                child: Image.asset(
                  'assets/images/version_up_close.png',
                  fit: BoxFit.fill,
                ),
                onTap: () {
                  Get.back();
                },
              )
      ],
    );
  }
}
