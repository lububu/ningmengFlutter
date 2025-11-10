import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';

/// 通用appber导航栏
class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  BuildContext context;

  /// 标题
  String title;

  /// 标题图片
  String titleImg;

  /// 背景颜色
  Color bgColor;

  /// 状态栏高度
  double titleHeight;

  /// 状态栏上内边距
  double paddingTop;

  /// 右边是否显示
  bool rightShow;

  /// 1：显示文字、2：显示图片
  int rightType;

  /// 右边文字
  String rightStr;

  /// 右边图片
  String rightImg;

  /// 右边事件
  Function? onRightClick;

  /// 右边事件
  Function? onLeftClick;

  MyAppBar(
    this.context,
    this.rightShow, {
    this.rightType = 1,
    this.title = '',
    this.titleImg = '',
    this.bgColor = Colors.transparent,
    this.titleHeight = 44,
    this.paddingTop = 0,
    this.rightStr = '',
    this.rightImg = '',
    this.onRightClick,
    this.onLeftClick,
  });

  @override
  Size get preferredSize => Size.fromHeight(paddingTop);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: titleHeight + 46,
      padding: EdgeInsets.only(
        top: preferredSize.height,
      ),
      color: bgColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          buildBackWidget(),
          buildTitleWidget(),
          rightShow == false
              ? Container(
                  width: 100.w,
                )
              : rightType == 1
                  ? buildRightTextWidget()
                  : buildRightImgWidget()
        ],
      ),
    );
  }

  /// 左边返回
  Widget buildBackWidget() {
    return GestureDetector(
      child: Container(
        width: 100.w,
        height: titleHeight,
        color: Colors.transparent,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 18, right: 18),
        child: Image.asset(
          'assets/images/back_img.webp',
          width: 26.w,
          height: 26.w,
        ),
      ),
      onTap: () {
        if (null == onLeftClick) {
          Get.back();
        } else {
          onLeftClick!();
        }
      },
    );
  }

  /// 中间标题
  Widget buildTitleWidget() {
    return title != '' ? Text(
      title,
      style: TextStyle(
        fontSize: 17.sp,
        fontWeight: FontWeight.w600,
        color: ColorUtil.color_54342F,
        decoration: TextDecoration.none,
      ),
    ) : titleImg == "" ? SizedBox() : Image.asset(
      titleImg,
    );
  }

  /// 右边文字
  Widget buildRightTextWidget() {
    return GestureDetector(
      child: Container(
        width: 100.w,
        height: titleHeight,
        color: Colors.transparent,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(left: 18, right: 18),
        child: Text(
          rightStr,
          style: TextStyle(fontSize: 12.sp, color: ColorUtil.color_54342F),
        ),
      ),
      onTap: () {
        onRightClick!();
      },
    );
  }

  /// 右边图片
  Widget buildRightImgWidget() {
    return GestureDetector(
      child: Container(
        width: 100.w,
        height: titleHeight,
        color: Colors.transparent,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(left: 18, right: 18),
        child: Image.asset(
          rightImg,
        ),
      ),
      onTap: () {
        onRightClick!();
      },
    );
  }
}
