import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:url_launcher/url_launcher.dart';

class LauncherUtil {
  static final List<Map<String, dynamic>> platforms = [
    {'platform':'微博', 'scheme': 'sinaweibo://userinfo?uid=7998657280', 'web': 'https://weibo.com/u/7998657280'},
    {'platform':'哔哩哔哩', 'scheme': 'bilibili://space/3546898398972504', 'web': 'https://space.bilibili.com/3546898398972504'},
    {'platform':'抖音', 'scheme': 'snssdk1128://user/profile/2390813840511161','web': 'https://www.douyin.com/user/2390813840511161'},
    {'platform':'快手', 'scheme': 'kwai://profile/3xwz9r4vdzctjkg', 'web': 'https://www.kuaishou.com/profile/3xwz9r4vdzctjkg'},
    {'platform':'视频号', 'scheme': 'weixin', 'web': ''},
    {'platform':'QQ频道', 'scheme': '', 'web': 'https://pd.qq.com/s/9jikb5lfq?b=9'},
    {'platform':'小红书', 'scheme': 'xhsdiscover://user/67ee64ea000000000e01e2e9', 'web': 'https://www.xiaohongshu.com/user/profile/67ee64ea000000000e01e2e9'},
  ];

  static Map<String, dynamic>? _getPlatformInfo(String platformName) {
    // 遍历列表查找匹配的平台
    for (var platform in platforms) {
      if (platform['platform'] == platformName) {
        return {
          'scheme': platform['scheme'],
          'web': platform['web']
        };
      }
    }
    return null;
  }

  static Future<void> launchPlatform(BuildContext context, String platform) async {
    try {
      Map<String, dynamic>? info = _getPlatformInfo(platform);
      String scheme = info?['scheme'];
      String webUrl = info?['web'];

      final uri = Uri.parse(scheme);

      // 尝试打开App
      if (scheme.isNotEmpty && await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
      // 降级到网页版
      else if (webUrl.isNotEmpty) {
        await launchUrl(
            Uri.parse(webUrl), mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      MyToastUtil.showFormalToast('跳转失败');
    }
  }
}