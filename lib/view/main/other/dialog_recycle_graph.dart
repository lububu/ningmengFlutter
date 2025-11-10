import 'dart:async';
import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/package_result.dart';
import 'package:mika/main.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/widgets/currency_widget.dart';

showPackageDialog() {
  Get.dialog(DialogRecycleGraph(), useSafeArea: false);
}

///背包图纸回收弹窗
class DialogRecycleGraph extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _DialogRecycleGraphState();
  }
}

class _DialogRecycleGraphState extends State<DialogRecycleGraph> {
  PackageItem? mSelectItem;

  PageController pageController = PageController();

  ///总分页数
  int pageCount = 1;

  ///当前分页
  int currentPage = 0;
  StreamSubscription? _listen;

  @override
  void initState() {
    super.initState();
    _listen = globalStoreData.mPackageData.listen((data) {
      _calculateData(data);
    });
    _calculateData(globalStoreData.mPackageData);
  }

  @override
  dispose() {
    _listen?.cancel();
    super.dispose();
  }

  _calculateData(List<PackageItem> packageData) {
    final size = packageData.length ?? 0;
    int count = (size / 6).toInt();
    if (size > 0 && size % 6 > 0) {
      count++;
    }
    setState(() {
      mSelectItem = packageData.firstOrNull;
      pageCount = max(count, 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 355.w,
                    height: 459.w,
                    child: Stack(
                      children: [
                        Image.asset(
                          fit: BoxFit.fill,
                          'assets/images/package_bg.webp',
                          width: 355.w,
                          height: 459.w,
                        ),
                        buildDetail(),
                        buildGrid(),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 28.w,
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Image.asset(
                        width: 30.w,
                        height: 30.w,
                        fit: BoxFit.fill,
                        assetPath("phone_dialog_close.webp")),
                  )
                ],
              ),
            ),
            _buildGoldCount()
          ],
        ));
  }

  ///商品列表
  buildGrid() {
    return Positioned(
        top: 244.w,
        left: 30.w,
        right: 30.w,
        child: Column(
          children: [
            Container(
              height: 172.w,
              child: PageView.builder(
                itemCount: pageCount,
                itemBuilder: (context, index) => Obx(() => _myStoreList(index)),
                controller: pageController,
              ),
            ),
            if (pageCount > 1)
              Container(
                margin: EdgeInsets.only(top: 10.w),
                width: 120.w,
                child: Stack(
                children: [
                  if (currentPage > 0)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () {
                          pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.ease);
                        },
                        child: Container(
                          padding: EdgeInsets.all(5.w),
                          child: Image.asset(
                              assetPath("main_store_change_page.png")),
                        ),
                      ),
                    ),
                  if (currentPage < (pageCount - 1))
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.ease);
                        },
                        child: Container(
                          padding: EdgeInsets.all(5.w),
                          child: Image.asset(
                              assetPath("main_store_change_page_next.png")),
                        ),
                      ),
                    ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      "${currentPage + 1}/${pageCount}",
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: Color(0xFF7C565B),
                          fontWeight: FontWeight.w700),
                    ),
                  )
                ],
              ),)
          ],
        ));
  }

  ///包裹列表
  Widget _myStoreList(int page) {
    print("创建页面");
    final data = globalStoreData.mPackageData;
    final list = data.sublist(
        page * pageCount, min(data.length, (page + 1) * pageCount));
    return GridView.builder(
      padding: const EdgeInsets.only(top: 0, left: 0, right: 0),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 9.w,
        crossAxisSpacing: 25.w,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        final item = list.elementAtOrNull(index);
        return GestureDetector(
          onTap: () {},
          child: AspectRatio(
            aspectRatio: 1,
            child: Stack(
              fit: StackFit.expand,
              children: [
                (item == null)
                    ? Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18.w),
                            color: const Color(0xFFFAE8D2)),
                      )
                    : _buildItem(item)
              ],
            ),
          ),
        );
      },
    );
  }

  _buildItem(PackageItem item) {
    final isSelect = item.name == mSelectItem?.name;
    return Stack(fit: StackFit.expand, children: [
      Image.asset(
          fit: BoxFit.fill,
          assetPath(isSelect
              ? "package_grid_select.webp"
              : "package_grid_unselect.webp")),
      Container(
          padding: EdgeInsets.all(10.w),
          child: CachedNetworkImage(
            imageUrl: item?.img ?? "",
            fit: BoxFit.fill,
            errorWidget: (context, url, error) => Image.asset(
                fit: BoxFit.fill,
                width: 44.w,
                height: 44.w,
                assetPath("default_img.webp")),
          )),
      Positioned(
          right: 0,
          bottom: 0,
          child: buildCountWidget(item?.count ?? 0, isSelect)),
    ]);
  }

  ///选中的商品详情
  buildDetail() {
    return Positioned(
        top: 144.w,
        left: 32.w,
        right: 32.w,
        height: 89.w,
        child: Stack(children: [
          Image.asset(
              width: 291.w,
              height: 89.w,
              fit: BoxFit.fill,
              assetPath("package_detail_bg.webp")),
          Positioned(
              left: 6.w,
              top: 0.w,
              child: Image.asset(
                  width: 88.w,
                  height: 84.w,
                  fit: BoxFit.fill,
                  assetPath("package_detail_icon_bg.webp"))),
          Positioned(
              left: 25.w,
              top: 19.w,
              child: CachedNetworkImage(
                imageUrl: mSelectItem?.img ?? "",
                width: 50.w,
                height: 50.w,
                fit: BoxFit.fill,
              )),
          Positioned(
              left: 63.w,
              top: 57.w,
              child: buildCountWidget(mSelectItem?.count ?? 0, true)),

          ///名称
          Positioned(
              top: 14.w,
              left: 94.w,
              right: 29.w,
              child: Container(
                alignment: Alignment.center,
                height: 23.w,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.fill,
                        image: AssetImage(
                            'assets/images/package_detail_title_bg.webp'))),
                child: Text(
                  mSelectItem?.name ?? "",
                  style: TextStyle(
                      color: const Color(0xffB57C00),
                      fontSize: 13.sp,
                      fontFamily: FontFamily.jcytFont,
                      fontWeight: FontWeight.w700),
                ),
              )),

          ///说明
          Positioned(
              top: 48.w,
              left: 101.w,
              right: 32.w,
              child: Container(
                alignment: Alignment.center,
                child: Text(
                  mSelectItem?.name ?? "",
                  style: TextStyle(
                      color: const Color(0xff7C565B),
                      fontSize: 11.sp,
                      fontFamily: FontFamily.jcytFont,
                      fontWeight: FontWeight.w700),
                ),
              ))
        ]));
  }

  Widget buildCountWidget(int count, bool isSelect) {
    return Container(
      width: 18.w,
      alignment: Alignment.center,
      height: 18.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(width: 1.w, color: Colors.white),
        color: isSelect ? const Color(0xFFF89F76) : const Color(0xFFF8BF79),
      ),
      child: Text(
        count.toString(),
        style: TextStyle(
            height: 1,
            color: Colors.white,
            fontSize: 12.sp,
            fontFamily: FontFamily.jcytFont,
            fontWeight: FontWeight.w700),
      ),
    );
  }

  _buildGoldCount() {
    return Positioned(
        right: 18.w,
        top: 51.w,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 12.w,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                Get.toNamed(Routes.fishStore, preventDuplicates: false);
              },
              child: FishWidget(),
            ),
            GestureDetector(
              onTap: () {
                Get.toNamed(Routes.fishStore, preventDuplicates: false);
              },
              child: DiamondWidget(),
            )
          ],
        ));
  }
}
