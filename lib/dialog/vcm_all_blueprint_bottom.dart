import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/dialog/vcm_all_blueprint_exchange_dialog.dart';
import 'package:mika/dialog/vcm_all_blueprint_exchange_get_dialog.dart';
import 'package:mika/main.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';
import '../bean/all_furniture_bean.dart';
import '../bean/design_make_bean.dart';
import '../core/utils/my_toast_util.dart';
import '../net/api.dart';
import '../user/user_center.dart';
import '../view/main/bean/store_data.dart';
showVcmAllBlueprintBottom(int activityId, String activityName) {
  Get.bottomSheet(
    isScrollControlled: true,
    enableDrag: false,
    VcmAllBlueprintBottom(activityId, activityName),
  );
}

/// 图纸工坊-全部图纸
class VcmAllBlueprintBottom extends StatefulWidget {

  int activityId;
  String activityName;

  VcmAllBlueprintBottom(this.activityId, this.activityName);

  @override
  State<StatefulWidget> createState() {
    return _VcmAllBlueprintBottomState();
  }
}

class _VcmAllBlueprintBottomState extends State<VcmAllBlueprintBottom> {

  final UserManager userManager = Get.find<UserManager>();
  List<Furniture> furnitureList = [];

  @override
  void initState() {
    super.initState();
    doHttpGetListAllFurniture();
  }

  @override
  void dispose() {
    super.dispose();
  }

  /// 获取全部图纸
  doHttpGetListAllFurniture() {
    Api.post((client) {
      return client.listAllFurniture(widget.activityId);
    }).then((result) async {
      setState(() {
        furnitureList = result?.items ?? [];
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 按等级分组
  Map<int, List<Furniture>> _groupByGrade() {
    Map<int, List<Furniture>> grouped = {};

    for (var item in furnitureList) {
      final grade = item.grade ?? 0;

      if (!grouped.containsKey(grade)) {
        grouped[grade] = [];
      }
      grouped[grade]!.add(item);
    }

    grouped.putIfAbsent(1, () => []); // SSR
    grouped.putIfAbsent(2, () => []); // SR
    grouped.putIfAbsent(3, () => []); // R

    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: GestureDetector(
            child: Container(
              color: Colors.transparent,
            ),
            onTap: (){
              Get.back();
            },
          ),
        ),
        Stack(
          children: [
            Container(
              width: double.infinity,
              height: 620.w,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                      'assets/images/vcm_all_blueprint_bottom_bg.webp'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: 20.w,),
                  Text(
                    '《${widget.activityName}》',
                    style: TextStyle(
                      color: ColorUtil.color_7C565B,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: "jnbbhFont",
                    ),
                  ),
                  SizedBox(height: 35.w,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '概率公示：',
                        style: TextStyle(
                          color: ColorUtil.color_7D565B,
                          fontSize: 12.sp,
                          fontFamily: "jcytFont",
                        ),
                      ),
                      Text(
                        'SSR',
                        style: TextStyle(
                            color: ColorUtil.color_FBA25B,
                            fontSize: 16.sp,
                            fontFamily: "jcytFont",
                            fontWeight: FontWeight.w700
                        ),
                      ),
                      Obx(() => Text(
                        ' ${globalStoreData.globalConfig.value?.ssrOdds ?? 0}%',
                        style: TextStyle(
                          color: ColorUtil.color_7D565B,
                          fontSize: 12.sp,
                          fontFamily: "jcytFont",
                        ),
                      )),
                      SizedBox(
                        width: 24.w,
                      ),
                      Text(
                        'SR',
                        style: TextStyle(
                            color: ColorUtil.color_FBA25B,
                            fontSize: 16.sp,
                            fontFamily: "jcytFont",
                            fontWeight: FontWeight.w700
                        ),
                      ),
                      Obx(() => Text(
                        ' ${globalStoreData.globalConfig.value?.srOdds ?? 0}%',
                        style: TextStyle(
                          color: ColorUtil.color_7D565B,
                          fontSize: 12.sp,
                          fontFamily: "jcytFont",
                        ),
                      )),
                      SizedBox(
                        width: 24.w,
                      ),
                      Text(
                        'R',
                        style: TextStyle(
                            color: ColorUtil.color_FBA25B,
                            fontSize: 16.sp,
                            fontFamily: "jcytFont",
                            fontWeight: FontWeight.w700
                        ),
                      ),
                      Obx(() => Text(
                        ' ${globalStoreData.globalConfig.value?.rOdds ?? 0}%',
                        style: TextStyle(
                          color: ColorUtil.color_7D565B,
                          fontSize: 12.sp,
                          fontFamily: "jcytFont",
                        ),
                      )),
                    ],
                  ),
                  SizedBox(height: 20.w,),
                  Image.asset(
                    'assets/images/vcm_all_blueprint_bottom_hr.webp',
                    width: 343.w,
                    height: 1.w,
                    fit: BoxFit.fill,
                  ),
                  SizedBox(height: 20.w,),
                  Expanded(
                    child: Container(
                      child: MediaQuery.removePadding(
                        context: Get.context!,
                        removeTop: true,
                        child: ListView.builder(
                          itemCount: 3,
                          itemBuilder: (context, index) {
                            return _buildItem(index);
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 0,
              child: GestureDetector(
                child: Container(
                  padding: EdgeInsets.only(top: 30.w, left: 12.w, bottom: 12.w),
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
              ),
            )
          ],
        )
      ],
    );
  }

  /// Item  0ssr 1sr 其他r
  Widget _buildItem(int index) {
    final grouped = _groupByGrade();

    // 确定当前显示的等级
    int grade;
    String title;

    switch (index) {
      case 0:
        grade = 3; // SSR
        title = 'SSR级：';
        break;
      case 1:
        grade = 2; // SR
        title = 'SR级：';
        break;
      default:
        grade = 1; // R
        title = 'R级：';
    }

    final currentList = grouped[grade] ?? [];

    // 从本地缓存获取用户家具ID列表
    final userFurnitureIds = globalStoreData.mUserInfoState.mAllFurniture.map((e) => e.id).toList();
    int collectedCount = currentList.where((item) => userFurnitureIds.contains(item.id)).length;

    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(left: 30.w, right: 30.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: grade == 3 ? ColorUtil.color_ED8F00 : grade == 2 ? ColorUtil.color_99D1FE : ColorUtil.color_98DAB4,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  fontFamily: "jnbbhFont",
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.w),
                  color: ColorUtil.color_FFDDCE,
                ),
                padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 4.w, bottom: 4.w),
                child: Row(
                  children: [
                    Text(
                      '已收集',
                      style: TextStyle(
                        color: ColorUtil.color_7D565B,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: "jcytFont",
                      ),
                    ),
                    Text(
                      '$collectedCount',
                      style: TextStyle(
                        color: ColorUtil.color_EA7E21,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: "jcytFont",
                      ),
                    ),
                    Text(
                      '/${currentList.length}',
                      style: TextStyle(
                        color: ColorUtil.color_7D565B,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: "jcytFont",
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.only(left: 22.w, right: 22.w, top: 14.w),
          child: GridView.builder(
            shrinkWrap: true,
            itemCount: currentList.length,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 10,
              crossAxisSpacing: 7,
              childAspectRatio: 0.9,
            ),
            itemBuilder: (context, gridIndex) {
              final item = currentList[gridIndex];
              final isCollected = checkFurniture(item.id);

              return GestureDetector(
                child: ColorFiltered(
                  colorFilter: isCollected
                      ? const ColorFilter.matrix(<double>[
                    1, 0, 0, 0, 0,
                    0, 1, 0, 0, 0,
                    0, 0, 1, 0, 0,
                    0, 0, 0, 1, 0,
                  ])
                      : const ColorFilter.matrix(<double>[
                    0.2126, 0.7152, 0.0722, 0, 0,
                    0.2126, 0.7152, 0.0722, 0, 0,
                    0.2126, 0.7152, 0.0722, 0, 0,
                    0,      0,      0,      1, 0,
                  ]),
                  child: Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                            grade == 3
                                ? 'assets/images/vcm_all_blueprint_bottom_item_ssr_bg.webp'
                                : grade == 2
                                ? 'assets/images/vcm_all_blueprint_bottom_item_sr_bg.webp'
                                : 'assets/images/vcm_all_blueprint_bottom_item_r_bg.webp'
                        ),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          margin: EdgeInsets.only(bottom: 12.w),
                          child: Image.network(
                            item.popImg ?? '',
                            width: 50.w,
                            height: 50.w,
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => Placeholder(),
                          ),
                        ),
                        Positioned(
                          bottom: 4.w,
                          child: Text(
                            item.name ?? '',
                            style: TextStyle(
                              color: ColorUtil.color_7D565B,
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                onTap: () {
                  showVcmAllBlueprintExchangeDialog(widget.activityName,item,isCollected).then((value) {
                    doHttpGetListAllFurniture();

                    Future.delayed(const Duration(milliseconds: 300), () {
                      showVcmAllBlueprintExchangeGetDialog(value);
                    });
                  });
                },
              );
            },
          ),
        ),
        SizedBox(height: 14.w),
        Image.asset(
          'assets/images/vcm_all_blueprint_bottom_hr.webp',
          width: 343.w,
          height: 1.w,
          fit: BoxFit.fill,
        ),
        SizedBox(height: 20.w),
      ],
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
