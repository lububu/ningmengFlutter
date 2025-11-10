import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mika/constant/mood.dart';

import '../constant/ColorUtil.dart';
import '../core/constant/Configs.dart';
import '../route/Routes.dart';

/// 隐私政策首次弹窗
class PrivacyDialog extends StatefulWidget {
  Function onCancel;
  Function onConfirm;

  PrivacyDialog({required this.onCancel, required this.onConfirm, Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _PrivacyDialog();
  }
}

class _PrivacyDialog extends State<PrivacyDialog> {
  final msg =
      "1、为了生成唯一推送目标ID及给您提供更稳定连续的推送服务和体验，我们接入的友盟SDK会申请获取您的设备信息(IMEI和Mac地址)和应用列表信息，SDK列表详见《隐私政策》完整版。\n2、为了缓存数据以节约用户流量，我们或读取外部存储器权限。\n3、我们为用户提供分享图片功能，会用到摄像头权限。";

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Stack(
            children: [
              Container(
                width: double.infinity,
                height: 626.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/privacy_img1.webp'),
                    fit: BoxFit.fill,
                  ),
                ),
                padding:const EdgeInsets.only(top: 44, bottom: 34, left: 30, right: 30),
                child: Column(
                  children: [
                    Text(
                      'Mika',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: ColorUtil.color_54342F,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.none,
                        fontFamily: 'jcytFont',
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      '个人信息保护指引',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: ColorUtil.color_54342F,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.none,
                        fontFamily: 'jcytFont',
                      ),
                    ),
                    SizedBox(height: 52.h),
                    Expanded(child: SingleChildScrollView(
                      child: Text.rich(TextSpan(
                        children: [
                          TextSpan(
                            text: "欢迎来到Mika~\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text:
                            "         我们深知个人信息对您的重要性，并会尽全力保护您的个人信息安全。在您使用Mika提供的服务前，请认真阅读",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                              text: "《用户协议》",
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: ColorUtil.color_FDC390,
                                fontWeight: FontWeight.w400,
                                decoration: TextDecoration.none,
                                height: 1.5,
                                fontFamily: 'jcytFont',),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Get.toNamed(Routes.webview, parameters: {
                                    "url": Configs.USER_AGREEMENT_URL,
                                    "title": '用户协议',
                                  });
                                }),
                          TextSpan(
                            text: "和",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                              text: "《隐私政策》",
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: ColorUtil.color_FDC390,
                                fontWeight: FontWeight.w400,
                                decoration: TextDecoration.none,
                                height: 1.5,
                                fontFamily: 'jcytFont',),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Get.toNamed(Routes.webview, parameters: {
                                    "url": Configs.PRIVACY_POLICY_URL,
                                    "title": '隐私政策',
                                  });
                                }),
                          TextSpan(
                            text: "全部条款，我们将严格按照前述政策，为您提供更好的服务。如您同意该隐私政策，请点击“同意”并开始使用我们的产品及服务。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         此外，在您首次安装时，我们会询问是否授权以下权限：\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         1.相机权限，用于哔哔场景中使用拍摄功能发送图片。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         2.读取/写入相册权限，用于哔哔、日记、mika相册、分享图片、更改头像场景中使用。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         3.存储权限，用于哔哔、日记、mika相册、分享图片、更改头像场景中使用。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         4.麦克风权限，用于哔哔、你说我猜、你演我猜、女巫的毒药、猫meme小剧场场景中使用。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         5.网络权限，用于与服务端进行通讯。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         6.通知权限，用于哔哔、默契、心情日记、纪念日场景中使用。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         7.允许应用读取开放匿名设备标识符，用于个性化广告推荐、广告归因以及广告效果优化场景中使用。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         8.读取日志权限，用于记录APP崩溃场景中使用。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         9.升级安装权限，用于应用下载升级安装场景中使用。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         10.允许查看 Wi-Fi状态，用于查看Wi-FI连接状态，查看网络变化，以及非Wi-Fi下提醒场景中使用。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         11.为了生成唯一推送目标ID及给您提供更稳定连续的推送服务和体验，我们接入的友盟SDK会申请获取您的设备信息(IMEI和Mac地址)和应用列表信息，SDK列表详见《隐私政策》完整版。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         12.为了确保应用正常运行，上报数据检测并优化应用，APP将收集设备信息、SD卡数据、IMEI、安装列表、设备序列号、加速度传感器、MAC等信息。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         13.因接入了广告投放和广告监测，我们接入了优量汇SDK、穿山甲广告SDK、百度联盟广告SDK、快手联盟SDK、GroMore移动广告聚合SDK。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         优量汇SDK将收集: \n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         涉及个人信息：粗略位置信息（基站、附近的WIFI、连接的WIFI）、精确位置信息、设备制造商、品牌、设备型号、操作系统版本、屏幕分辨率、屏幕方向、屏幕DPI、IP地址、网络类型、运营商、时区、设备名称、系统启动时间、系统语言、磁盘空间、设备姿态、设备标识符（Android：OAID、ODID、Android_ID，iOS：IDFV、IDFA）、宿主应用的包名、版本号、宿主应用的进程名称、运行状态、可疑行为、应用列表、应用安装信息、产品交互数据、广告数据（展示、点击、转化广告数据、点击数据）、崩溃数据、性能数据、磁力、加速度、重力、陀螺仪传感器、压力传感器基础信息；\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         百度联盟广告SDK将收集：\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         涉及个人信息：设备信息:设备品牌、型号、软件系统版本、分辨率、网络信号强度、磁盘总空间、系统内存空间、屏幕宽高，屏幕像素密度，系统版本号，设备厂商，设备型号，手机运营商、SIM卡信息、手机重启信息、手机系统更新时间、手机系统创建时间、IDFA（仅iOS端采集）、OAID基础信息；IMEI（仅Andriod端采集）；传感器信息（使用摇一摇创新交互广告）；网络状态（判断网络状态、提供不同类型广告）；开发者应用信息：应用包名、应用签名、版本号、应用前后台状态、运行进程信息；软件列表信息（仅Android端采集）；位置信息:地理位置；广告信息：操作记录、点击、展示、转化交互数据；性能数据：崩溃数据、性能数据、IMSI、设备序列号；\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         穿山甲广告SDK将收集: \n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         涉及个人信息：设备信息：设备品牌、型号、软件系统版本、屏幕密度、屏幕分辨率、设备语言、设备时区、sim卡信息（mcc&mnc）、CPU信息、可用存储空间大小基础信息；Android ID、OAID；手机系统重启时间、磁盘总空间、系统总内存空间、IDFV；ODID；设备MAC地址（为iOS端，则仅适用于IOS3200以下版本）；设备标识符（IMEI、IMSI、ICCID、GAID（仅GMS服务）、MEID、硬件序列号build_serial，具体字段因软硬件版本不同而存在差异）；设备标识符（IDFA，具体字段因软硬件版本不同而存在差异）；OAID；网络信息：运营商信息、Wi-Fi状态、网络信号强度、IP地址；应用信息：应用包名、运行中的进程信息、版本号、应用前后台状态；软件列表信息；传感器信息：线性加速度传感器、磁场传感器、旋转矢量传感器、加速度传感器、陀螺仪传感器；广告信息：对广告的展示、点击及转化交互数据；位置信息：精确位置信息、经度、纬度、粗略位置信息（WiFi列表、WLAN接入点（SSID，BSSID）、基站）；性能数据：崩溃数据、性能数据；\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         快手联盟SDK将收集：\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         涉及个人信息：基础信息：设备品牌、设备型号、软件系统版本、存储信息、设备时区、设备语言、网络信息、可用存储空间大小、CPU信息、屏幕密度、屏幕分辨率基础信息；设备标识：Android ID、OAID、OAID、手机系统重启时间、磁盘总空间、系统总内存空间、IDFV、设备标识符(IMEI、IMSI、ICCID)、设备IP、设备标识符(IDFA)；位置信息：精确位置信息(GPS)、粗略位置信息(WiFi信息、WLAN接入点(如SSID,BSSID)、基站信息)、IP地址、MAC地址；应用信息：应用安装列表；其他信息：陀螺仪传感器、加速度传感器、sim卡激活信息、传感器信息；相关系统权限申请：读写存储权限；\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         GroMore移动广告聚合SDK将收集: \n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         涉及个人信息：设备品牌、型号、操作系统及api版本信息、系统时区、系统语言、屏幕密度、屏幕分辨率、CPU信息、IDFV、设备标识符（如AndroidID、设备序列号build_serial、GAID、IMEI、MEID、设备MAC地址、OAID、IMSI，具体字段因软硬件版本不同而存在差异）、IDFA、应用包名、版本号、IP 地址、运营商信息、WiFi状态、移动国家码、系统国家/区域信息、精确位置信息、粗略位置信息（WiFi列表、WLAN接入点（如SSID，BSSID））、用户操作/行为日志信息、网络接入方式、类型、状态、网络质量数据。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         更多详情可在隐私政策中进行查看。\n",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                          TextSpan(
                            text: "         拒绝授权权限不会影响您正常使用Mika其他功能。",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtil.color_845D5B,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration.none,
                              height: 1.5,
                              fontFamily: 'jcytFont',
                            ),
                          )
                        ],
                      )),
                    )),
                    Container(
                      margin: const EdgeInsets.only(top: 18),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            child: Container(
                              width: 150.w,
                              height: 44.h,
                              margin: const EdgeInsets.only(right: 6),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                    'assets/images/login_dialog_one_left_btn.webp',),
                                  fit: BoxFit.contain,
                                  // centerSlice: Rect.fromLTRB(20, 15, 90, 35),
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '不同意',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            onTap: () {
                              Get.back();
                              widget.onCancel();
                            },
                          ),
                          GestureDetector(
                            child: Container(
                              width: 150.w,
                              height: 44.h,
                              margin: const EdgeInsets.only(left: 6),
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/login_dialog_one_right_btn.webp'),
                                  fit: BoxFit.contain,
                                  // centerSlice: Rect.fromLTRB(20, 15, 90, 35),
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '同意',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            onTap: () {
                              Get.back();
                              widget.onConfirm();
                            },
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
