import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/phone/view.dart';
import 'package:mika/view/utils/dash_decoration.dart';
import 'package:mika/view/weeklyContest/decoration/scene/scene_for_weekly.dart';
import 'package:screenshot/screenshot.dart';

import 'logic.dart';
import 'state.dart';

///主题周赛装扮页面
class DecorationPage extends StatelessWidget {
  DecorationPage({Key? key}) : super(key: key);

  final DecorationLogic logic = Get.put(DecorationLogic());
  final DecorationState state = Get.find<DecorationLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => Stack(
            children: [
              Container(
                color: Colors.white,
              ),
              Column(
                children: [
                  Expanded(
                      child: Screenshot(
                          controller: logic.controller,
                          child: SceneForWeeklyView(logic.sceneLogic))),
                  Container(
                    color: const Color(0xFFC3CE96),
                    height: 110.w,
                    width: 375.w,
                  )
                ],
              ),
              _buildStoreWidget(),
            ],
          )),
    );
  }

  ///底部仓库
  Widget _buildStoreWidget() {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      bottom: logic.sceneLogic.state.inEdit.value
          ? (logic.sceneLogic.state.storeExpand.value ? 0.w : -250.w)
          : -390.w,
      // 通过bottom属性控制位置
      left: 0,
      right: 0,
      height: 390.w,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            top: 26.w,
            child: Image.asset(
              centerSlice: const Rect.fromLTRB(160, 60, 200, 70),
              assetPath("main_store_bg.png"),
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
              right: 95.w,
              child: Builder(
                  builder: (context) => GestureDetector(
                        onTap: () => logic.exitEdit(context),
                        child: Image.asset(
                            fit: BoxFit.fill,
                            assetPath("main_store_close.webp"),
                            height: 30.w,
                            width: 50.w),
                      ))),
          Positioned(
            right: 31.w,
            child: GestureDetector(
              onTap: (){
                logic.saveEdit();
              }.myThrottle(milliseconds: 3000),
              child: Image.asset(assetPath("main_store_save.png"),
                  height: 30.w, width: 50.w),
            ),
          ),
          Positioned(
            ///一级分类
            top: 47.w,
            height: 30.w,
            left: 0,
            right: 0,
            child: ListView.separated(
                padding: EdgeInsets.only(left: 17.w),
                separatorBuilder: (context, index) => SizedBox(
                      width: 7.w,
                      height: 1,
                    ),
                itemCount: state.parentCatList.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final item = state.parentCatList[index];
                  return GestureDetector(
                    onTap: () => logic.parentCateSelect(item),
                    child: Container(
                      width: 64.w,
                      height: 30.w,
                      decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(15)),
                          color: item.id == state.selectParentCatID.value
                              ? const Color(0xFFF7C592)
                              : const Color(0xFFF6F3EE)),
                      alignment: Alignment.center,
                      child: Text(
                        item.name,
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF7C565B)),
                      ),
                    ),
                  );
                }),
          ),
          Positioned(
            top: 94,
            left: 14,
            right: 14,
            height: 39,
            child: Image.asset(
              assetPath("main_store_subtype_bg.png"),
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            ///二级分类
            top: 94,
            left: 17,
            right: 17,
            height: 39,
            child: ListView.separated(
                separatorBuilder: (context, index) => const SizedBox(
                      width: 2,
                    ),
                itemCount: state.catList.length + 1,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final item = index == 0 ? null : state.catList[index - 1];
                  return GestureDetector(
                      onTap: () => logic.childCateSelect(item?.id ?? 0),
                      child: Obx(() => Opacity(
                            opacity: (item?.id ?? 0) == state.selectCatID.value
                                ? 1
                                : 0.5,
                            child: Container(
                              width: 56.w,
                              height: 39.w,
                              alignment: Alignment.center,
                              child: (index == 0)
                                  ? Image.asset(assetPath(
                                      "furniture_subtype_icon_all.png"))
                                  : CachedNetworkImage(
                                      imageUrl: item?.icon ?? "",
                                      errorWidget: (c, a, tr) => Image.asset(
                                          assetPath(
                                              "furniture_subtype_icon_all.png")),
                                    ),
                            ),
                          )));
                }),
          ),
          Positioned(
            top: 150,
            left: 0,
            bottom: 0,
            right: 0,
            child: Obx(() =>
                state.furniture.isNotEmpty ? _buildPage() : _emptyStore()),
          ),
        ],
      ),
    );
  }

  Widget _emptyStore() {
    return GestureDetector(
      onTap: () {
        Get.dialog(PhonePage(),
            arguments: {"force_show_goods_page": "true"},
            useSafeArea: false,
            barrierColor: const Color(0x99000000));
      },
      child: Container(
        padding: EdgeInsets.only(top: 20.w),
        alignment: Alignment.center,
        child: Column(
          spacing: 10.w,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              assetPath("main_store_empty.png"),
            ),
            const Text(
              "什么也没有哦，快去挣鱼干给mika买家具吧～",
              style: TextStyle(
                fontSize: 11,
                color: Color(0xFF6C6058),
              ),
            ),
            SizedBox(
              height: 4.w,
            ),
            Image.asset(
              fit: BoxFit.fill,
              width: 123.w,
              height: 45.w,
              assetPath("main_store_to_goods_button.webp"),
            ),
          ],
        ),
      ),
    );
  }

  final pageCount = 8;

  ///仓库数据列表
  Widget _buildPage() {
    print("刷新仓库界面");
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          padding: EdgeInsets.only(left: 16.w, right: 16.w),
          height: 166,
          child: PageView.builder(
            itemCount: state.totalPage.value,
            itemBuilder: (context, index) => Obx(() => _myStoreList(index)),
            controller: logic.pageController,
          ),
        ),
        if (state.totalPage.value > 1)
          Positioned(
              bottom: 20,
              left: 10,
              right: 10,
              height: 40.w,
              child: Stack(
                children: [
                  if (state.currentPage.value > 0)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () {
                          logic.pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.ease);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          child: Image.asset(
                              assetPath("main_store_change_page.png")),
                        ),
                      ),
                    ),
                  if (state.currentPage.value < (state.totalPage.value - 1))
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          logic.pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.ease);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          child: Image.asset(
                              assetPath("main_store_change_page_next.png")),
                        ),
                      ),
                    ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      "${state.currentPage.value + 1}/${state.totalPage.value}",
                      style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF7C565B),
                          fontWeight: FontWeight.w700),
                    ),
                  )
                ],
              ))
      ],
    );
  }

  ///家具列表
  Widget _myStoreList(int page) {
    final list = state.furniture.sublist(
        page * pageCount, min(state.furniture.length, (page + 1) * pageCount));

    print("创建页面:${ list.length}   ${state.furniture.length}");
    return GridView.builder(
      padding: const EdgeInsets.only(top: 0, left: 0, right: 0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final item = list.elementAt(index);
        return GestureDetector(
          onTap: () => logic.storeFurnitureClick(item),
          child: AspectRatio(
            aspectRatio: 1,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Obx(() => Container(
                      decoration:
                          (logic.sceneLogic.state.inReplaceFurniture.value !=
                                      null &&
                                  item.id ==
                                      logic.sceneLogic.state.inReplaceFurniture
                                          .value!.id)
                              ? DashDecoration(
                                  color: const Color(0x73FDE8C3),
                                  lineColor: const Color(0xFFF6BD5C),
                                  strokeWidth: 1.5,
                                  radius: const Radius.circular(16),
                                  pointWidth: 6,
                                  step: 6,
                                  span: 6)
                              : BoxDecoration(
                                  color: const Color(0xFFF6F3EE),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            child: CachedNetworkImage(
                              imageUrl: item.popImg ?? "",
                            ),
                          ),
                          if (!item.justReplace())
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Container(
                                width: 19.w,
                                height: 19.w,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: const Color(0xFFFFF2DD),
                                    border: Border.all(
                                        color: Colors.white, width: 1)),
                                child: Text(
                                  textAlign: TextAlign.center,
                                  (((item.count ?? 0) - (item.usedCount)))
                                      .toString(),
                                  style: const TextStyle(
                                      color: Color(0xFF7C565B),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700),
                                ),
                              ),
                            )
                        ],
                      ),
                    ))
              ],
            ),
          ),
        );
      },
    );
  }
}
