import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../bean/lllustrated_details_bean.dart';
import '../../../../constant/ColorUtil.dart';
import '../../../../core/utils/my_toast_util.dart';
import '../../../../core/widget/gain_rewards/number_bounce_counter.dart';
import '../../../../main.dart';
import '../../../../route/Routes.dart';

Future<dynamic> showIllustratedGuideFurnitureDialog(String name, Furnitures bean) {
  return showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      useRootNavigator: true,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: PopScope(
              canPop: true,
              child: IllustratedGuideFurnitureDialog(name: name, bean: bean,)),
        );
      });
}

/// 图鉴家具详情
class IllustratedGuideFurnitureDialog extends StatefulWidget {

  /// 图鉴名称
  String name;
  /// 家具类型
  Furnitures bean;

  IllustratedGuideFurnitureDialog(
      {required this.name, required this.bean, Key? key,})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _IllustratedGuideFurnitureDialogState();
  }
}

class _IllustratedGuideFurnitureDialogState extends State<IllustratedGuideFurnitureDialog> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 800.h,
      child: ColorFiltered(
        colorFilter: checkFurniture(widget.bean.id!) ? const ColorFilter.matrix(<double>[
          1, 0, 0, 0, 0,
          0, 1, 0, 0, 0,
          0, 0, 1, 0, 0,
          0, 0, 0, 1, 0,
        ]) : const ColorFilter.matrix(<double>[
          0.2126, 0.7152, 0.0722, 0, 0, // 红色通道
          0.2126, 0.7152, 0.0722, 0, 0, // 绿色通道
          0.2126, 0.7152, 0.0722, 0, 0, // 蓝色通道
          0,      0,      0,      1, 0, // 透明度通道保持不变
        ]),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 272.w,
                  height: 302.h,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image:
                      AssetImage(widget.bean.grade == 3 ? 'assets/images/illustrated_guide_furniture_dialog_ssr_bg.webp' : 'assets/images/illustrated_guide_furniture_dialog_sr_bg.webp'
                      ),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 211.w,
                        height: 62.w,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image:
                            AssetImage(widget.bean.grade == 3 ? 'assets/images/illustrated_guide_furniture_dialog_bg_top.webp' : 'assets/images/illustrated_guide_furniture_dialog_bg_sr_top.webp'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        padding: EdgeInsets.only(bottom: 12.w),
                        alignment: Alignment.center,
                        child: Text(
                          widget.name,
                          style: TextStyle(
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w700,
                              color: ColorUtil.color_7D565B
                          ),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 145.w,
                              height: 145.w,
                              decoration: const BoxDecoration(
                                color: ColorUtil.color_60E5DECA,
                                borderRadius: BorderRadius.all(Radius.circular(73)),
                              ),
                              padding: EdgeInsets.all(25.w),
                              child: Column(
                                children: [
                                  Image.network(
                                    '${widget.bean.popImg}',
                                    fit: BoxFit.contain,
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        width: 251.w,
                        height: 80.w,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image:
                            AssetImage(widget.bean.grade == 3 ? 'assets/images/illustrated_guide_furniture_dialog_bg_btm.webp' : 'assets/images/illustrated_guide_furniture_dialog_bg_sr_btm.webp'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        padding: EdgeInsets.only(top: 22.w),
                        child: Column(
                          children: [
                            Text(
                              '${widget.bean.name}',
                              style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w700,
                                  color: ColorUtil.color_7D565B
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: widget.bean.grade == 3 ? ColorUtil.color_ED8F00 : ColorUtil.color_64ADE6,
                                borderRadius: const BorderRadius.all(Radius.circular(10)),
                              ),
                              padding: EdgeInsets.only(left: 8.w, right: 8.w),
                              child: Text(
                                '${widget.bean.cateName}-${widget.bean.parentCateName}',
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Colors.white
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                GestureDetector(
                  child: Container(
                    color: Colors.transparent,
                    padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 16.w, bottom: 12.w),
                    child: Image.asset(
                      'assets/images/diamond_to_fish_dialog_close.webp',
                      width: 30.w,
                      height: 30.w,
                      fit: BoxFit.fill,
                    ),
                  ),
                  onTap: (){
                    Get.back();
                  },
                )
              ],
            ),
            Positioned(
              right: 30.w,
              top: 190.w,
              child: Image.asset(
                widget.bean.grade == 3 ? 'assets/images/illustrated_guide_details_dialog_ssr_img.webp' : 'assets/images/illustrated_guide_details_dialog_sr_img.webp',
                fit: BoxFit.fill,
                width: 94.w,
                height: 94.w,
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 判断是否有对应的家具
  bool checkFurniture(int furnitureId) {
    // 获取用户所有家具并提取id
    var allFurniture = globalStoreData.mUserInfoState.mAllFurniture;
    List<int> idList = allFurniture.map((item) => item.id).toList();
    return idList.contains(furnitureId);
  }
}
