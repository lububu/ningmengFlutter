import 'package:flutter/services.dart';

/// 输入中文过滤
class ChineseInputFormatter extends TextInputFormatter {
  static final RegExp _chineseRegExp = RegExp(r'^[\u4e00-\u9fa5]*$');

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    // 如果处于输入法组合文本输入状态，暂不处理
    if (newValue.composing.isValid) {
      return newValue;
    }
    // 过滤非中文字符
    String filteredText = newValue.text.replaceAll(RegExp(r'[^\u4e00-\u9fa5]'), '');
    // 如果内容未变化，直接返回
    if (filteredText == newValue.text) {
      return newValue;
    }
    // 调整光标位置到末尾
    return TextEditingValue(
      text: filteredText,
      selection: TextSelection.collapsed(offset: filteredText.length),
    );
  }
}