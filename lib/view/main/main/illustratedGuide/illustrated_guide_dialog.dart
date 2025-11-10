import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../bean/lllustrated_bean.dart';
import '../../../../constant/ColorUtil.dart';
import '../../../../core/utils/my_toast_util.dart';
import '../../../../core/widget/gain_rewards/number_bounce_counter.dart';
import '../../../../dialog/gain_rewards_dialog.dart';
import '../../../../main.dart';
import '../../../../message/message_manager.dart';
import '../../../../net/api.dart';
import '../../../../route/Routes.dart';
import '../../../../user/user_center.dart';
import 'illustrated_guide_details_dialog.dart';
import 'illustrated_guide_get_icon.dart';

Future<dynamic> showIllustratedGuideDialog() {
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
              child: IllustratedGuideDialog()),
        );
      });
}

/// 图鉴
class IllustratedGuideDialog extends StatefulWidget {

  IllustratedGuideDialog(
      {Key? key,})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _IllustratedGuideDialogState();
  }
}

class _IllustratedGuideDialogState extends State<IllustratedGuideDialog> with SingleTickerProviderStateMixin{

  /// 状态栏高度
  var statusBarHeight = 0.0;

  /// 分页图鉴数据
  List<LllustratedItem> illustratedList = [];
  /// 所有图鉴数据
  List<LllustratedItem> allIllustratedList = [];
  /// 图鉴已拥有列表
  List<int> obtainedIds = [];

  /// 当前页码
  var currentPage = 1;

  /// 每页条数
  var pageSize = 4;

  /// 总页数
  var totalPage = 1;

  @override
  void initState() {
    super.initState();
    doHttpGetIllustratedGuideList();
    statusBarHeight = MediaQuery.of(Get.context!).padding.top;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 800.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Stack(
            children: [
              Container(
                width: 376.w,
                height: 600.h,
                margin: const EdgeInsets.only(top: 24),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image:
                    AssetImage('assets/images/illustrated_guide_dialog_bg.webp'),
                    fit: BoxFit.fill, // 完全填充
                  ),
                ),
                child: Column(
                  children: [
                    _buildGrid(),
                    _buildTurnPage()
                  ],
                ),
              ),
              Positioned(
                right: 0,
                child: GestureDetector(
                  child: Container(
                    padding: EdgeInsets.only(top: 55.w, left: 12.w, bottom: 12.w),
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
          ),
          _buildGameCurrency()
        ],
      ),
    );
  }

  /// GridView
  Widget _buildGrid(){
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(top: 92.w, left: 10.w, right: 10.w),
        child: GridView.builder(
          shrinkWrap: true,
          itemCount: illustratedList.length,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 6,
            crossAxisSpacing: 6,
            childAspectRatio: 0.88,
          ),
          itemBuilder: (context, index) {
            return _buildItem(index);
          },
        ),
      ),
    );
  }

  /// Item
  Widget _buildItem(int index){
    // 是否已集齐
    bool isCollected = checkAllFurniture(illustratedList[index].furnitureIds);
    return Container(
      padding: EdgeInsets.only(top: 6.w, left: 4.w),
      child: GestureDetector(
        child: Transform.rotate(
          angle: 0.1,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              ColorFiltered(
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
                child: Container(
                  width: 168.w,
                  height: 194.w,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image:
                      NetworkImage(illustratedList[index].img),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: isCollected ? 130.w : 134.w, right: 10.w),
                    child: Text(
                      '《${illustratedList[index].name}》',
                      style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          fontFamily: "jnbbhFont",
                          color: isCollected ? ColorUtil.color_976518 : ColorUtil.color_7C565B
                      ),
                    ),
                  ),
                  isCollected ? _buildCollected(index) : _buildNotCollected(index)
                ],
              )
            ],
          ),
        ),
        onTap: (){
          showIllustratedGuideDetailsDialog(illustratedList[index].id);
        },
      ),
    );
  }

  /// 未收集齐
  Widget _buildNotCollected(int index) {
    return Container(
      margin: EdgeInsets.only(right: 6.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '已收集 ',
            style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                fontFamily: "jnbbhFont",
                color: ColorUtil.color_A3878B
            ),
          ),
          Text(
            '${getObtainedFurnitureCount(illustratedList[index].furnitureIds)}',
            style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                fontFamily: "jnbbhFont",
                color: ColorUtil.color_FBA25B
            ),
          ),
          Text(
            '/${illustratedList[index].furnitureIds.length}',
            style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                fontFamily: "jnbbhFont",
                color: ColorUtil.color_A3878B
            ),
          )
        ],
      ),
    );
  }

  /// 已收集齐
  Widget _buildCollected(int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 61.w,
          height: 19.w,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image:
              AssetImage('assets/images/illustrated_guide_dialog_item_yjq.webp'),
              fit: BoxFit.fill, // 完全填充
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            '已集齐',
            style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                fontFamily: "jnbbhFont",
                color: Colors.white
            ),
          ),
        ),
        isObtainedAllReward(illustratedList[index].id)
            ? SizedBox(width: 19.w)
            : GestureDetector(
          child: const IllustratedGuideGetIcon(),
          onTap: (){
            doHttpTakeIllustrationAward(illustratedList[index].id);
          },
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
              Get.toNamed(Routes.fishStore, preventDuplicates: false, arguments: {"entranceName": "图鉴弹窗小鱼干"});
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
              Get.toNamed(Routes.fishStore, preventDuplicates: false, arguments: {"index":1,"entranceName": "图鉴弹窗钻石"});
            },
          )
        ],
      ),
    );
  }

  /// 分页
  Widget _buildTurnPage(){
    return Container(
      width: double.infinity,
      height: 60.w,
      margin: EdgeInsets.only(bottom: 18.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            child: Container(
              padding: EdgeInsets.only(left: 50.w, right: 18.w, bottom: 20.w, top: 14.w),
              color: Colors.transparent,
              child: currentPage > 1 ? Image.asset(
                'assets/images/illustrated_guide_dialog_left.webp',
                width: 13.w,
                height: 17.w,
                fit: BoxFit.fill,
              ) : Container(
                width: 13.w,
              ),
            ),
            onTap: (){
              setState(() {
                if(currentPage > 1){
                  currentPage -= 1;
                  updateCurrentPageData();
                }
              });
            },
          ),

          Text(
            '$currentPage/$totalPage',
            style: TextStyle(
                fontSize: 14.sp,
                color: ColorUtil.color_A79063
            ),
          ),

          GestureDetector(
            child: Container(
              padding: EdgeInsets.only(left: 18.w, right: 50.w, bottom: 20.w, top: 14.w),
              color: Colors.transparent,
              child: currentPage < totalPage ? Image.asset(
                'assets/images/illustrated_guide_dialog_right.webp',
                width: 13.w,
                height: 17.w,
                fit: BoxFit.fill,
              ) : Container(
                width: 13.w,
              ),
            ),
            onTap: (){
              setState(() {
                if(currentPage < totalPage){
                  currentPage += 1;
                  updateCurrentPageData();
                }
              });
            },
          ),
        ],
      ),
    );
  }

  /// 获取图鉴列表
  doHttpGetIllustratedGuideList() {
    Api.post((client) {
      return client.listIllustration();
    }).then((result) async {
      setState(() {
        // 保存所有数据
        allIllustratedList = result?.items ?? [];
        obtainedIds = result?.obtainedIds ?? [];

        // 计算总页数（每页4条）
        totalPage = (allIllustratedList.length / pageSize).ceil();
        if (totalPage == 0) totalPage = 1;

        // 更新当前页数据
        updateCurrentPageData();
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 更新当前页数据
  void updateCurrentPageData() {
    final startIndex = (currentPage - 1) * pageSize;
    var endIndex = startIndex + pageSize;

    if (endIndex > allIllustratedList.length) {
      endIndex = allIllustratedList.length;
    }

    setState(() {
      illustratedList = allIllustratedList.sublist(startIndex, endIndex);
    });
  }

  /// 领取奖励
  doHttpTakeIllustrationAward(int id) {
    Api.post((client) {
      return client.takeIllustrationAward(id);
    }).then((result) async {
      doHttpGetIllustratedGuideList();

      globalStoreData.hasUnReceiveBlueprint.value = checkUnclaimedRewards();

      showGainRewardsDialog(result!.awards![0], endAction: (msg) {
        Get.find<UserManager>().loadFishCount();
        MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_FISH_COUNT);
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 判断图鉴里家具是否集齐
  bool checkAllFurniture(List<int> furnitureIds) {
    // 获取用户所有家具并提取id
    var allFurniture = globalStoreData.mUserInfoState.mAllFurniture;
    List<int> idList = allFurniture.map((item) => item.id).toList();
    final allIdList = Set<int>.from(idList);
    return allIdList.containsAll(furnitureIds);
  }

  /// 获取图鉴集齐家具数量
  int getObtainedFurnitureCount(List<int> furnitureIds) {
    // 获取用户所有家具并提取id
    var allFurniture = globalStoreData.mUserInfoState.mAllFurniture;
    List<int> idList = allFurniture.map((item) => item.id).toList();
    final allFurnitureIds = Set<int>.from(furnitureIds);
    return allFurnitureIds.intersection(idList.toSet()).length;
  }

  /// 是否领取过图鉴集齐奖励
  bool isObtainedAllReward(int id) {
    return obtainedIds.contains(id);
  }

  /// 检查是否有未领取的集齐图鉴奖励
  bool checkUnclaimedRewards() {
    // 获取用户所有家具ID
    final userFurnitureIds = globalStoreData.mUserInfoState.mAllFurniture
        .map((f) => f.id)
        .toList();
    // 遍历所有图鉴
    for (final item in allIllustratedList) {
      // 检查是否集齐所有家具
      final isCollected = item.furnitureIds.every((id) => userFurnitureIds.contains(id));
      // 检查是否已领取奖励
      final isRewardTaken = obtainedIds.contains(item.id);
      // 如果集齐但未领取
      if (isCollected && !isRewardTaken) {
        // 存在未领取奖励
        return true;
      }
    }
    // 没有未领取奖励
    return false;
  }

}
