import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';

//聊天页面举报弹窗
class SelectImg extends Dialog {
  const SelectImg({required this.onResult, super.key});

  final Function(int) onResult;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Column(
        spacing: 20,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding:
                const EdgeInsets.only(left: 40, right: 40, top: 14, bottom: 14),
            decoration: const BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.fill,
                    centerSlice: const Rect.fromLTRB(100, 45, 120, 55),
                    image: AssetImage("assets/images/dialog_content_bg.png"))),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => {Get.back(), onResult(0)},
                  child: Container(
                    color: const Color(0x00ffffff),
                    alignment: Alignment.center,
                    height: 50,
                    child: const Text(
                      "相册",
                      style: TextStyle(
                          fontSize: 16,
                          color: ColorUtil.color_7C565B,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
                const Divider(
                  height: 1,
                  color: Color(0xFFD6D6D6),
                ),
                GestureDetector(
                  onTap: () => {Get.back(), onResult(1)},
                  child: Container(
                    color: const Color(0x00ffffff),
                    alignment: Alignment.center,
                    height: 50,
                    child: const Text(
                      "拍照",
                      style: TextStyle(
                          fontSize: 16,
                          color: ColorUtil.color_7C565B,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                )
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.only(left: 18, right: 18),
            child: GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.fill,
                        image: AssetImage(
                            "assets/images/jc_not.webp"))),
                height: 56,
                child: const Text(
                  "取消",
                  style: TextStyle(
                      fontSize: 18,
                      color: ColorUtil.color_7C565B,
                      fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
          Container(
            height: 40,
          ),
        ],
      ),
    );
  }
}
