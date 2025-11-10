import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/share_util.dart';

import '../../../../utils/utils.dart';
import '../core/utils/my_toast_util.dart';
import '../utils/save_to_album.dart';

shareImage(Uint8List bytes) {
  Get.dialog(ShareImgDialog(bytes),
      barrierDismissible: true,
      useSafeArea: false,
      barrierColor: ColorUtil.color_dialog_bg,
      transitionDuration: const Duration(milliseconds: 300));
}

///分享图片弹窗
class ShareImgDialog extends StatefulWidget {
  Uint8List bytes;

  ShareImgDialog(this.bytes, {Key? key}) : super(key: key);

  ///图片数据

  @override
  State<StatefulWidget> createState() {
    return ShareImgDialogState();
  }
}

class ShareImgDialogState extends State<ShareImgDialog> {
  final UserManager userManager = Get.find<UserManager>();
  var signTime = "";
  var show = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() => show = true); // 在布局完成后触发动画
    });
  }

// 保持原有的返回处理逻辑
  Future<void> _handleBackPressed() async {
    setState(() => show = false); // 触发关闭动画
    await Future.delayed(const Duration(milliseconds: 300)); // 等待动画完成
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false, // 禁用直接返回
        onPopInvokedWithResult: (didPop, re) async {
          if (!didPop) {
            await _handleBackPressed(); // 触发自定义返回逻辑
          }
        },
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                  top: 66,
                  left: 16,
                  right: 16,
                  bottom: 144,
                  child: AnimatedScale(
                    curve: Curves.easeInCubic,
                    scale: show ? 1 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: Image.memory(this.widget.bytes),
                  )),
              AnimatedPositioned(
                left: 0,
                right: 0,
                duration: const Duration(milliseconds: 300),
                bottom: !show ? -150.w : 37.w,
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildShareIcon("微信", "share_wx_icon.png", () {
                      _shareCertificate(context, 0);
                    }),
                    _buildShareIcon("QQ", "share_qq_icon.png", () {
                      _shareCertificate(context, 1);
                    }),
                    _buildShareIcon("本地", "share_save_icon.png", () {
                      _shareCertificate(context, 2);
                    })
                  ],
                ),
              )
            ],
          ),
        ));
  }

  _buildShareIcon(String title, String iconName, Function action) {
    return GestureDetector(
      onTap: () => action(),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 5,
          children: [
            Image.asset(
              assetPath(iconName),
              width: 46.w,
              height: 46.w,
              fit: BoxFit.fill,
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 12, color: Colors.white),
            ),
          ]),
    );
  }

  _shareCertificate(BuildContext context, int type) async {
    print("分享");
    switch (type) {
      case 0:
        {
          //将图片数据保存到本地文件夹，不用放到相册里边
          final path = await SaveToAlbum.saveImageToPrivateDir(widget.bytes);

          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToWx(File(path!));
          }
          break;
        }
      case 1:
        {
          final path = await SaveToAlbum.saveImageToPrivateDir(widget.bytes);

          print("分享${path}");
          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToQQ(File(path!));
          }

          break;
        }
      case 2:
        {
          MyToastUtil.showFormalToast("保存成功辣~");
          SaveToAlbum.onSaveScreenshot(context, widget.bytes);
          break;
        }
    }
  }
}
