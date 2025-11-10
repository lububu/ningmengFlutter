import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/net/api.dart';
import '../../../../bean/lllustrated_details_bean.dart';
import '../../../../constant/ColorUtil.dart';
import '../../../../core/utils/my_toast_util.dart';
import '../../../../core/widget/gain_rewards/number_bounce_counter.dart';
import '../../../../main.dart';
import '../../../../route/Routes.dart';
import 'illustrated_guide_furniture_dialog.dart';

Future<dynamic> showIllustratedGuideDetailsDialog(int id) {
  return showDialog(
      context: Get.context!,
      barrierColor: Colors.transparent,
      barrierDismissible: true,
      useRootNavigator: true,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: PopScope(
              canPop: true,
              child: IllustratedGuideDetailsDialog(id: id,)),
        );
      });
}

/// 图鉴详情
class IllustratedGuideDetailsDialog extends StatefulWidget {

  int id;

  IllustratedGuideDetailsDialog(
      {required this.id, Key? key,})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _IllustratedGuideDetailsDialogState();
  }
}

class _IllustratedGuideDetailsDialogState extends State<IllustratedGuideDetailsDialog> {

  /// 状态栏高度
  var statusBarHeight = 0.0;

  LllustratedDetailsBean? bean;

  @override
  void initState() {
    super.initState();
    statusBarHeight = MediaQuery.of(Get.context!).padding.top;
    doHttpGetIllustratedGuideList();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 800.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 376.w,
            height: 600.h,
            margin: const EdgeInsets.only(top: 24),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image:
                AssetImage('assets/images/illustrated_guide_details_dialog_bg.webp'),
                fit: BoxFit.fill, // 完全填充
              ),
            ),
            child: Column(
              children: [
                _buildTop(),
                _buildGridView()
              ],
            ),
          ),
          _buildGameCurrency()
        ],
      ),
    );
  }

  /// GridView
  Widget _buildGridView() {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(top: 20.w, bottom: 35.w, left: 21.w, right: 7.w),
        child: GridView.builder(
          itemCount: bean?.furnitures?.length ?? 0,
          padding: const EdgeInsets.symmetric(horizontal: 0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            return _buildItem(index);
          },
        ),
      ),
    );
  }

  /// Item
  Widget _buildItem(int index) {
    bool isCollected = checkFurniture(bean?.furnitures?[index].id ?? 0);
    return GestureDetector(
      child: ColorFiltered(
        colorFilter: isCollected ? const ColorFilter.matrix(<double>[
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
          children: [
            Container(
              width: 108.w,
              height: 120.w,
              margin: EdgeInsets.only(top: 8.w, right: 8.w),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image:
                  AssetImage(bean?.furnitures?[index].grade == 3 ? 'assets/images/illustrated_guide_details_dialog_ssr_bg.webp' : 'assets/images/illustrated_guide_details_dialog_sr_bg.webp'),
                  fit: BoxFit.fill, // 完全填充
                ),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(top: 12.w, left: 12.w, right: 12.w),
                      child: Image.network(
                        bean?.furnitures?[index].popImg ?? '',
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  Container(
                    width: 101.w,
                    height: 30.w,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image:
                        AssetImage(bean?.furnitures?[index].grade == 3 ? 'assets/images/illustrated_guide_details_dialog_ssr_bg1.webp' : 'assets/images/illustrated_guide_details_dialog_sr_bg1.webp'),
                        fit: BoxFit.fill, // 完全填充
                      ),
                    ),
                    alignment: Alignment.center,
                    padding: EdgeInsets.only(top: 4.w),
                    child: Text(
                      bean?.furnitures?[index].name ?? '',
                      style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w700,
                          color: ColorUtil.color_7D565B
                      ),
                    ),
                  )
                ],
              ),
            ),
            Positioned(
              right: 0,
              child: Image.asset(
                bean?.furnitures?[index].grade == 3 ? 'assets/images/illustrated_guide_details_dialog_ssr_img.webp' : 'assets/images/illustrated_guide_details_dialog_sr_img.webp',
                fit: BoxFit.fill,
                width: 46.w,
                height: 46.w,
              ),
            )
          ],
        ),
      ),
      onTap: (){
        showIllustratedGuideFurnitureDialog(bean!.name!,bean!.furnitures![index]);
      },
    );
  }

  /// 顶部布局
  Widget _buildTop() {
    return Column(
      children: [
        SizedBox(height: 15.w,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(width: 37.w,),
            Stack(
              children: [
                Container(
                  width: 272.w,
                  height: 79.w,
                  padding: EdgeInsets.only(left: 12.w, bottom: 12.w),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                      AssetImage('assets/images/illustrated_guide_details_dialog_title_bg.webp'),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    bean?.name != null ? '《${bean?.name ?? ''}》' : '',
                    style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: "jnbbhFont",
                        color: ColorUtil.color_7C565B
                    ),
                  ),
                ),
                Positioned(
                  left: 16.w,
                  child: Image.asset(
                    'assets/images/illustrated_guide_details_dialog_sz.webp',
                    width: 45.w,
                    height: 60.w,
                    fit: BoxFit.fill,
                  ),
                )
              ],
            ),
            GestureDetector(
              child: Container(
                padding: EdgeInsets.only(left: 12.w, bottom: 12.w, top: 7.w),
                color: Colors.transparent,
                child: Image.asset(
                  'assets/images/illustrated_guide_dialog_close.webp',
                  width: 37.w,
                  height: 40.w,
                  fit: BoxFit.fill,
                ),
              ),
              onTap: (){
                Get.back();
              },
            )
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '已收集：',
              style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorUtil.color_7D565B
              ),
            ),
            Text(
              bean?.furnitureIds != null ? '${getObtainedFurnitureCount(bean?.furnitureIds ?? [])}' : '',
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorUtil.color_FBA25B
              ),
            ),
            Text(
              bean?.furnitureIds?.length != null ? '/${bean?.furnitureIds?.length}' : '',
              style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorUtil.color_7D565B
              ),
            )
          ],
        )
      ],
    );
  }

  /// 游戏币
  Widget _buildGameCurrency() {
    return Positioned(
      right: 0,
      top: statusBarHeight - 20.w,
      child: Row(
        children: [
          GestureDetector(
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                Container(
                  height: 32.w,
                  margin: EdgeInsets.only(left: 10.w),
                  padding: EdgeInsets.only(left: 40.w, right: 8.w),
                  decoration: BoxDecoration(
                    color: ColorUtil.color_FFFBF5,
                    border: Border.all(
                      color: ColorUtil.color_7C565B,
                      width: 2.w, // 边框宽度
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(18)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Obx(() => RollingText(
                        num: globalStoreData.fishCount.value,
                      )),
                      SizedBox(
                        width: 6.w,
                      ),
                      Image.asset(
                        'assets/images/task_add.png',
                        fit: BoxFit.fill,
                      )
                    ],
                  ),
                ),
                Container(
                  width: 42.w,
                  height: 42.w,
                  decoration: BoxDecoration(
                    color: ColorUtil.color_FFFBF5,
                    border: Border.all(
                      color: ColorUtil.color_7C565B,
                      width: 2.w, // 边框宽度
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(99)),
                  ),
                  child: Image.asset(
                    'assets/images/task_yg.png',
                    fit: BoxFit.fill,
                  ),
                )
              ],
            ),
            onTap: () {
              Get.toNamed(Routes.fishStore, preventDuplicates: false, arguments: {"entranceName": "图鉴详情弹窗小鱼干"});
            },
          ),

          SizedBox(width: 8.w,),

          GestureDetector(
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                Container(
                  height: 32.w,
                  margin: EdgeInsets.only(left: 10.w),
                  padding: EdgeInsets.only(left: 40.w, right: 8.w),
                  decoration: BoxDecoration(
                    color: ColorUtil.color_FFFBF5,
                    border: Border.all(
                      color: ColorUtil.color_7C565B,
                      width: 2.w, // 边框宽度
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(18)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Obx(() => RollingText(
                        num: globalStoreData.mProperty.value?.stones ?? 0,
                      )),
                      SizedBox(
                        width: 6.w,
                      ),
                      Image.asset(
                        'assets/images/task_add.png',
                        fit: BoxFit.fill,
                      )
                    ],
                  ),
                ),
                Container(
                  width: 42.w,
                  height: 42.w,
                  decoration: BoxDecoration(
                    color: ColorUtil.color_FFFBF5,
                    border: Border.all(
                      color: ColorUtil.color_7C565B,
                      width: 2.w, // 边框宽度
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(99)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/fish_store_img1.webp',
                        width: 24.w,
                        height: 24.w,
                        fit: BoxFit.fill,
                      )
                    ],
                  ),
                )
              ],
            ),
            onTap: () {
              Get.toNamed(Routes.fishStore, preventDuplicates: false, arguments: {"index":1,"entranceName": "图鉴详情弹窗钻石"});
            },
          )
        ],
      ),
    );
  }

  /// 获取图鉴详情
  doHttpGetIllustratedGuideList() {
    Api.post((client) {
      return client.illustrationDetail(widget.id);
    }).then((result) async {
      setState(() {
        bean = result;
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 判断是否有对应的家具
  bool checkFurniture(int furnitureId) {
    // 获取用户所有家具并提取id
    var allFurniture = globalStoreData.mUserInfoState.mAllFurniture;
    List<int> idList = allFurniture.map((item) => item.id).toList();
    return idList.contains(furnitureId);
  }

  /// 获取图鉴集齐家具数量
  int getObtainedFurnitureCount(List<int> furnitureIds) {
    // 获取用户所有家具并提取id
    var allFurniture = globalStoreData.mUserInfoState.mAllFurniture;
    List<int> idList = allFurniture.map((item) => item.id).toList();
    final allFurnitureIds = Set<int>.from(furnitureIds);
    return allFurnitureIds.intersection(idList.toSet()).length;
  }

}
