import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../constant/ColorUtil.dart';

/// 选择星座弹窗
class InformationConstellationBottom extends StatefulWidget {

  /// 传进来的默认星座
  String defaultConstellation;

  Function onCancel;
  Function onConfirm;

  InformationConstellationBottom({
    required this.defaultConstellation,
    required this.onCancel,
    required this.onConfirm,
    Key? key
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _InformationConstellationBottom();
  }
}

class _InformationConstellationBottom extends State<InformationConstellationBottom> {

  int selectIndex = 0;

  @override
  void initState() {
    super.initState();
    selectIndex = returnStrs().indexWhere((v) => v == widget.defaultConstellation);
  }
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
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
                    widget.onConfirm(returnStr(selectIndex));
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
                        onSelectedItemChanged: (int index) {  },
                        children:  const [],
                      ),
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
                        scrollController: FixedExtentScrollController(initialItem: selectIndex),
                        onSelectedItemChanged: (int index) {
                          print('当前选中的星座为：${returnStr(index)}');
                          selectIndex = index;
                        },
                        children: returnItems(),
                      )
                    ],
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  List<Widget> returnItems(){
    List<Widget> items = [];
    items.add(
      Center(
        child: Text(
          '水瓶座',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: ColorUtil.color_54342F,
            decoration: TextDecoration.none,
            fontFamily: 'jcytFont',
          ),
        ),
      ),
    );
    items.add(
      Center(
        child: Text(
          '双鱼座',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: ColorUtil.color_54342F,
            decoration: TextDecoration.none,
            fontFamily: 'jcytFont',
          ),
        ),
      ),
    );
    items.add(
      Center(
        child: Text(
          '白羊座',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: ColorUtil.color_54342F,
            decoration: TextDecoration.none,
            fontFamily: 'jcytFont',
          ),
        ),
      ),
    );
    items.add(
      Center(
        child: Text(
          '金牛座',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: ColorUtil.color_54342F,
            decoration: TextDecoration.none,
            fontFamily: 'jcytFont',
          ),
        ),
      ),
    );
    items.add(
      Center(
        child: Text(
          '双子座',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: ColorUtil.color_54342F,
            decoration: TextDecoration.none,
            fontFamily: 'jcytFont',
          ),
        ),
      ),
    );
    items.add(
      Center(
        child: Text(
          '巨蟹座',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: ColorUtil.color_54342F,
            decoration: TextDecoration.none,
            fontFamily: 'jcytFont',
          ),
        ),
      ),
    );
    items.add(
      Center(
        child: Text(
          '狮子座',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: ColorUtil.color_54342F,
            decoration: TextDecoration.none,
            fontFamily: 'jcytFont',
          ),
        ),
      ),
    );
    items.add(
      Center(
        child: Text(
          '处女座',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: ColorUtil.color_54342F,
            decoration: TextDecoration.none,
            fontFamily: 'jcytFont',
          ),
        ),
      ),
    );
    items.add(
      Center(
        child: Text(
          '天秤座',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: ColorUtil.color_54342F,
            decoration: TextDecoration.none,
            fontFamily: 'jcytFont',
          ),
        ),
      ),
    );
    items.add(
      Center(
        child: Text(
          '天蝎座',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: ColorUtil.color_54342F,
            decoration: TextDecoration.none,
            fontFamily: 'jcytFont',
          ),
        ),
      ),
    );
    items.add(
      Center(
        child: Text(
          '射手座',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: ColorUtil.color_54342F,
            decoration: TextDecoration.none,
            fontFamily: 'jcytFont',
          ),
        ),
      ),
    );
    items.add(
      Center(
        child: Text(
          '摩羯座',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: ColorUtil.color_54342F,
            decoration: TextDecoration.none,
            fontFamily: 'jcytFont',
          ),
        ),
      ),
    );
    return items;
  }

  List<String> returnStrs(){
    List<String> strs = [];
    strs.add('水瓶座');
    strs.add('双鱼座');
    strs.add('白羊座');
    strs.add('金牛座');
    strs.add('双子座');
    strs.add('巨蟹座');
    strs.add('狮子座');
    strs.add('处女座');
    strs.add('天秤座');
    strs.add('天蝎座');
    strs.add('射手座');
    strs.add('摩羯座');
    return strs;
  }

  String returnStr(int index){
    return returnStrs()[index];
  }

}

