import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../constant/ColorUtil.dart';
import '../../../core/constant/Configs.dart';
import '../../../route/Routes.dart';

/// 购买须知
class PuyInstructionsWidget extends StatelessWidget {

  final keywords = ["《会员服务协议》", "《购买协议》", "《隐私政策》", "《用户协议》"];
  String text;

  PuyInstructionsWidget({required this.text, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildTip();
  }

  _buildTip() {
    return Container(
      margin: EdgeInsets.only(left: 18.w, right: 18.w, top: 30.w, bottom: 30.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '购买须知',
            style: TextStyle(
                fontSize: 12.sp,
                color: ColorUtil.color_7C565B,
                fontWeight: FontWeight.w700
            ),
          ),
          SizedBox(height: 6.w),
          Text.rich(
            TextSpan(
              style: TextStyle(
                  fontSize: 11.sp,
                  color: ColorUtil.color_B29791
              ),
              children: _parseTextWithParagraphs(text, keywords),
            ),
          )
        ],
      ),
    );
  }

  /// 解析整体段落
  List<InlineSpan> _parseTextWithParagraphs(String text, List<String> keywords) {
    final spans = <InlineSpan>[];

    // 使用正则表达式匹配所有段落
    final RegExp exp = RegExp(r'(\d+\..*?)(?=\d+\.|$)');
    final matches = exp.allMatches(text);

    int lastIndex = 0;
    for (final match in matches) {
      // 添加段落前的文本
      if (match.start > lastIndex) {
        spans.add(TextSpan(
            text: text.substring(lastIndex, match.start),
            style: TextStyle(
                fontSize: 11.sp,
                color: ColorUtil.color_B29791
            )
        ));
      }

      // 添加段落内容
      final paragraph = match.group(0)!;
      spans.add(WidgetSpan(
          child: Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                    fontSize: 11.sp,
                    color: ColorUtil.color_B29791
                ),
                children: _parseParagraph(paragraph, keywords),
              ),
            ),
          )
      ));

      lastIndex = match.end;
    }

    // 添加剩余文本
    if (lastIndex < text.length) {
      spans.add(TextSpan(
          text: text.substring(lastIndex),
          style: TextStyle(
              fontSize: 11.sp,
              color: ColorUtil.color_B29791
          )
      ));
    }

    return spans;
  }

  /// 解析单个段落
  List<TextSpan> _parseParagraph(String paragraph, List<String> keywords) {
    final spans = <TextSpan>[];
    int lastIndex = 0;

    for (final keyword in keywords) {
      final index = paragraph.indexOf(keyword, lastIndex);
      if (index == -1) continue;

      // 添加关键词前的普通文本
      if (index > lastIndex) {
        spans.add(TextSpan(
            text: paragraph.substring(lastIndex, index),
            style: TextStyle(
                fontSize: 11.sp,
                color: ColorUtil.color_B29791
            )
        ));
      }

      // 添加可点击关键词
      spans.add(TextSpan(
          text: keyword,
          style: TextStyle(
            fontSize: 11.sp,
            color: ColorUtil.color_96BEED,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () => handleKeywordTap(keyword)
      ));

      lastIndex = index + keyword.length;
    }

    // 添加剩余文本
    if (lastIndex < paragraph.length) {
      spans.add(TextSpan(
          text: paragraph.substring(lastIndex),
          style: TextStyle(
              fontSize: 11.sp,
              color: ColorUtil.color_B29791
          )
      ));
    }

    return spans;
  }

  /// 关键词点击事件
  handleKeywordTap(String keyword) {
    if (keyword == keywords[0]) {
      // 跳转会员服务协议
      Get.toNamed(Routes.webview, parameters: {
        "url": Configs.APPURLMEMBERSERVICES,
        "title": '会员服务协议',
      });
    } else if (keyword == keywords[1]) {
      // 跳转购买协议
      Get.toNamed(Routes.webview, parameters: {
        "url": Configs.BYE_PRIVACY,
        "title": '购买协议',
      });
    } else if (keyword == keywords[2]) {
      // 跳转隐私政策
      Get.toNamed(Routes.webview, parameters: {
        "url": Configs.PRIVACY_POLICY_URL,
        "title": '隐私政策',
      });
    } else if (keyword == keywords[3]) {
      // 跳转用户协议
      Get.toNamed(Routes.webview, parameters: {
        "url": Configs.USER_AGREEMENT_URL,
        "title": '用户协议',
      });
    }
  }
}
