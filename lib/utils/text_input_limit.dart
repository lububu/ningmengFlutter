import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/utils/my_toast_util.dart';

class LengthFormatter extends LengthLimitingTextInputFormatter {
  LengthFormatter(super.maxLength);
  var showToast = true;
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    // log("formatEditUpdate");
    // if (maxLength != null &&
    //     maxLength! > 0 &&
    //     newValue.text.characters.length > maxLength!) {
    //   MyToastUtil.showFormalToast("不能超过${maxLength!}字呦");
    // }

    // 只在输入完成时检查长度（即当新值比旧值短时，说明是删除操作或者输入法确认文本）
    if (showToast && maxLength != null &&
        maxLength! > 0 &&
        newValue.text.characters.length > maxLength! &&
        newValue.text.length > oldValue.text.length) {
      MyToastUtil.showFormalToast("不能超过${maxLength!}字呦");
    }
    return super.formatEditUpdate(oldValue, newValue);
  }
}

class ComposingTextLimiter extends TextInputFormatter {
  final int maxLength;

  ComposingTextLimiter({required this.maxLength});

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    // 当正在输入法组合中时，允许超出长度限制
    if (newValue.composing.isValid) {
      return newValue;
    }

    // 当组合完成时，检查长度
    if (newValue.text.characters.length > maxLength) {
      return oldValue;
    }

    return newValue;
  }
}

class SettingManager {
  ///跳转app系统设置页面
  static void openAppSettings() async {
    const String settingsUrl = 'app-settings:';
    if (await canLaunchUrl(Uri.parse(settingsUrl))) {
      await launchUrl(Uri.parse(settingsUrl));
    } else {
      debugPrint('无法打开设置页面');
    }
  }
}
