import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../constant/ColorUtil.dart';

/// 选择性别弹窗
class InformationSexBottom extends StatefulWidget {
  /// 传进来的默认性别
  String defaultSex;

  Function onCancel;
  Function onConfirm;

  InformationSexBottom(
      {required this.defaultSex,
      required this.onCancel,
      required this.onConfirm,
      Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _InformationSexBottom();
  }
}

class _InformationSexBottom extends State<InformationSexBottom> {
  int selectIndex = 0;
  @override
  void initState() {
    super.initState();
    selectIndex = widget.defaultSex == '女' ? 0 : 1;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 28, right: 28),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                child: Image.asset(
                  'assets/images/idb_img2.png',
                ),
                onTap: () {
                  Get.back();
                  widget.onCancel();
                },
              ),
              GestureDetector(
                child: Image.asset(
                  'assets/images/idb_img3.png',
                ),
                onTap: () {
                  Get.back();
                  widget.onConfirm(selectIndex == 0 ? '女' : '男');
                },
              )
            ],
          ),
        ),
        Stack(
          children: [
            Container(
              width: double.infinity,
              height: 54.h,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/idb_img1.png'),
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Container(
              color: Colors.white,
              margin: const EdgeInsets.only(top: 40),
              padding: const EdgeInsets.only(bottom: 40),
              child: SizedBox(
                height: 190.h,
                child: Stack(
                  children: [
                    /// 用于配合样式的，没任何用
                    CupertinoPicker(
                      itemExtent: 50.h,
                      selectionOverlay: Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(left: 24, right: 24),
                        /*decoration: BoxDecoration(
                                color: ColorUtil.color_F3A2CC,
                                borderRadius:
                                const BorderRadius.all(Radius.circular(16)),
                                border: Border.all(
                                  color: ColorUtil.color_54342F,
                                  width: 1.w,
                                ),
                              )*/
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/idb_img4.png'),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      onSelectedItemChanged: (int index) {},
                      children: const [],
                    ),

                    /// 真实的
                    CupertinoPicker(
                      looping: false, // 控制选项是否可以循环
                      itemExtent: 50.h, // 子项高度
                      useMagnifier: true, // 是否使用放大镜效果
                      magnification: 1.2, // 放大倍数
                      diameterRatio: 1.05, // 滚动柱曲率
                      // 设置选中项的背景样式
                      selectionOverlay: Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(left: 24, right: 24),
                      ),
                      // 控制器，可以通过此属性来设置初始选中的项
                      scrollController:
                      FixedExtentScrollController(initialItem: selectIndex),
                      onSelectedItemChanged: (int index) {
                        print('当前选中的元素索引为：${index == 0 ? '女' : '男'}');
                        selectIndex = index;
                      },
                      children: [
                        Center(
                          child: Text(
                            '女',
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w600,
                              color: ColorUtil.color_54342F,
                              decoration: TextDecoration.none,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                        ),
                        Center(
                          child: Text(
                            '男',
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w600,
                              color: ColorUtil.color_54342F,
                              decoration: TextDecoration.none,
                              fontFamily: 'jcytFont',
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        )
      ],
    );
  }
}
