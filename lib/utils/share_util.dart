import 'dart:io';
import 'package:tencent_kit/tencent_kit.dart';
import 'package:wechat_kit/wechat_kit.dart';

import '../constant/login.dart';
import '../core/utils/my_toast_util.dart';

class ShareUtil {

  /// 分享图片到微信
  static ShareImageToWx(File file) async {
    await WechatKitPlatform.instance.registerApp(
      appId: LoginConstant.WX_APP_ID,
      universalLink: LoginConstant.WX_UNIVERSALLINK,
    );
    var isWxInstalled = await WechatKitPlatform.instance.isInstalled();
    if (isWxInstalled) {
      await WechatKitPlatform.instance.shareImage(
        scene: WechatScene.kSession,
        imageUri: Uri.file(file.path),
      );
    } else {
      MyToastUtil.showFormalToast("没有安装微信");
    }
  }

  static ShareImageToWxFriends(File file) async {
    await WechatKitPlatform.instance.registerApp(
      appId: LoginConstant.WX_APP_ID,
      universalLink: LoginConstant.WX_UNIVERSALLINK,
    );
    var isWxInstalled = await WechatKitPlatform.instance.isInstalled();
    if (isWxInstalled) {
      await WechatKitPlatform.instance.shareImage(
        scene: WechatScene.kTimeline,
        imageUri: Uri.file(file.path),
      );
    } else {
      MyToastUtil.showFormalToast("没有安装微信");
    }
  }

  /// 分享图片到QQ
  static ShareImageToQQ(File file) async {
    await TencentKitPlatform.instance.setIsPermissionGranted(granted: true);
    await TencentKitPlatform.instance.registerApp(
      appId: LoginConstant.QQ_APP_ID,
      universalLink: LoginConstant.QQ_UNIVERSALLINK,
    );
    var isQQInstalled = await TencentKitPlatform.instance.isQQInstalled();
    if (isQQInstalled) {
      await TencentKitPlatform.instance.shareImage(
        scene: TencentScene.kScene_QQ,
        imageUri: Uri.file(file.path),
      );
    } else {
      MyToastUtil.showFormalToast("没有安装QQ");
    }
  }

  static ShareUrlToWx(String url) async {
    await WechatKitPlatform.instance.registerApp(
      appId: LoginConstant.WX_APP_ID,
      universalLink: LoginConstant.WX_UNIVERSALLINK,
    );
    var isWxInstalled = await WechatKitPlatform.instance.isInstalled();
    if (isWxInstalled) {
      await WechatKitPlatform.instance.shareWebpage(
        scene: WechatScene.kSession,
        title: "Mika闺蜜养成日常",description: "快去和ta开启云养宠，一起贴贴~",
        webpageUrl: url,
      );
    } else {
      MyToastUtil.showFormalToast("没有安装微信");
    }
  }

  static ShareUrlToQQ(String url) async {
    await TencentKitPlatform.instance.setIsPermissionGranted(granted: true);
    await TencentKitPlatform.instance.registerApp(
      appId: LoginConstant.QQ_APP_ID,
      universalLink: LoginConstant.QQ_UNIVERSALLINK,
    );
    var isQQInstalled = await TencentKitPlatform.instance.isQQInstalled();
    if (isQQInstalled) {
      await TencentKitPlatform.instance.shareWebpage(
        scene: TencentScene.kScene_QQ,
        title: "Mika闺蜜养成日常",summary: "快去和ta开启云养宠，一起贴贴~",
        targetUrl: url,
        imageUri: Uri.parse("http://d.lmfasting.cn/yunshou/3a1ad2ab55d8684b6c70745369256081.png"),
      );
    } else {
      MyToastUtil.showFormalToast("没有安装QQ");
    }
  }

  /// 分享图片到QQ空间
  static ShareImageToQZone(File file) async {
    await TencentKitPlatform.instance.setIsPermissionGranted(granted: true);
    await TencentKitPlatform.instance.registerApp(
      appId: LoginConstant.QQ_APP_ID,
      universalLink: LoginConstant.QQ_UNIVERSALLINK,
    );
    var isQQInstalled = await TencentKitPlatform.instance.isQQInstalled();
    if (isQQInstalled) {
      await TencentKitPlatform.instance.shareMood(
        scene: TencentScene.kScene_QZone,
        imageUris: [Uri.file(file.path)],
      );
    } else {
      MyToastUtil.showFormalToast("没有安装QQ");
    }
  }
}

