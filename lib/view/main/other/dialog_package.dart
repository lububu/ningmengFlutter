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
import 'package:mika/view/main/other/dialog_blue_graph_intro.dart';
import 'package:mika/view/widgets/currency_widget.dart';

showPackageDialog() {
  Get.dialog(DialogPackage(), barrierDismissible: true, useSafeArea: false);
}

///背包弹窗
class DialogPackage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _DialogPackageState();
  }
}

class _DialogPackageState extends State<DialogPackage> {
  PackageItem? mSelectItem;

  PageController pageController = PageController();

  ///总分页数
  int pageCount = 1;
  int countInPage = 6;

  ///当前分页
  int currentPage = 0;
  StreamSubscription? _listen;
  List<PackageItem> mPackageData = [];

  @override
  void initState() {
    super.initState();

    _listen = globalStoreData.mPackageData.listen((data) {
      print("包裹数据更新");
      mergeData();
    });
    mergeData();

    pageController.addListener(() {
      setState(() {
        currentPage = pageController.page!.round();
      });
    });
    Get.find<UserManager>().loadPackageData();
  }

  mergeData() {
    final aa = globalStoreData.mPackageData;
    final data = <PackageItem>[];
    final adCoupon = globalStoreData.mProperty.value?.adCoupon ?? 0;
    if (adCoupon > 0) {
      data.add(PackageItem(
          "免广告券", "使用该道具可以免看1个小视频呦，钻石商店的转盘无法使用", "package_ad_icon.webp",
          type: "ad", count: adCoupon));
    }
    data.addAll(aa);
    setState(() {
      mPackageData = data;
    });

    _calculateData(data);

    print("背包:${data.length}");
  }

  @override
  dispose() {
    _listen?.cancel();
    pageController.dispose();
    super.dispose();
  }

  _recycleGraph() {
    showBlueGraphIntroDialog();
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
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      child: Stack(
        children: [
          GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Container(
              color: Colors.transparent,
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 355.w,
                  height: 459.w,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Image.asset(
                        fit: BoxFit.fill,
                        'assets/images/package_bg.webp',
                        width: 355.w,
                        height: 459.w,
                      ),
                      if (mPackageData.isNotEmpty == true) buildDetail(),
                      if (mPackageData.isNotEmpty == true) buildGrid(),
                      if (mPackageData.isNotEmpty != true)
                        Positioned(
                            top: 187.w,
                            child: Column(
                              spacing: 10.w,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                    width: 241.w,
                                    height: 153.w,
                                    fit: BoxFit.fill,
                                    assetPath("package_empty_icon.webp")),
                                Text("什么也没有捏TVT",
                                    style: TextStyle(
                                        fontSize: 14.sp,
                                        color: const Color(0xFF846065),
                                        fontFamily: FontFamily.jcytFont,
                                        fontWeight: FontWeight.w700))
                              ],
                            ))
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
      ),
    );
  }

  ///商品列表
  buildGrid() {
    print("创建页面");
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
                itemBuilder: (context, index) => _myStoreList(index),
                controller: pageController,
              ),
            ),
            if (pageCount > 1)
              Container(
                margin: EdgeInsets.only(top: 3.w),
                width: 120.w,
                child: Stack(
                  alignment: Alignment.center,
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
                            color: Colors.transparent,
                            padding: EdgeInsets.all(10.w),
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
                            color: Colors.transparent,
                            padding: EdgeInsets.all(10.w),
                            child: Image.asset(
                                assetPath("main_store_change_page_next.png")),
                          ),
                        ),
                      ),
                    Text(
                      "${currentPage + 1}/${pageCount}",
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF7C565B),
                          fontWeight: FontWeight.w700),
                    )
                  ],
                ),
              )
          ],
        ));
  }

  ///包裹列表
  Widget _myStoreList(int page) {
    final list = mPackageData.sublist(
        page * countInPage, min(mPackageData.length, (page + 1) * countInPage));

    return GridView.builder(
      padding: const EdgeInsets.only(top: 0, left: 0, right: 0),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 9.w,
        crossAxisSpacing: 25.w,
      ),
      itemCount: countInPage,
      itemBuilder: (context, index) {
        final item = list.elementAtOrNull(index);
        return GestureDetector(
          onTap: () {
            if (item == null) {
              return;
            }
            setState(() {
              mSelectItem = item;
            });
          },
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
    final isSelect = item == mSelectItem;
    return Stack(fit: StackFit.expand, children: [
      Image.asset(
          fit: BoxFit.fill,
          assetPath(isSelect
              ? "package_grid_select.webp"
              : "package_grid_unselect.webp")),
      Container(
          padding: EdgeInsets.all(10.w),
          alignment: Alignment.center,
          child: item.type == "ad"
              ? Image.asset(
                  width: 55.w,
                  height: 55.w,
                  assetPath("package_ad_icon.webp"),
                  fit: BoxFit.fill,
                )
              : CachedNetworkImage(
                  imageUrl: item?.img ?? "",
                  fit: BoxFit.fill,
                  width: 48.w,
                  height: 48.w,
                  errorWidget: (context, url, error) => Image.asset(
                      fit: BoxFit.fill, assetPath("default_img.webp")),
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
          (mSelectItem?.type == "ad")
              ? Positioned(
                  left: 22.w,
                  top: 13.w,
                  child: Image.asset(
                    assetPath("package_ad_icon.webp"),
                    width: 55.w,
                    height: 55.w,
                    fit: BoxFit.fill,
                  ))
              : Positioned(
                  left: 25.w,
                  top: 19.w,
                  child: CachedNetworkImage(
                    imageUrl: mSelectItem?.img ?? "",
                    width: 48.w,
                    height: 48.w,
                    errorWidget: (context, url, error) => Image.asset(
                        width: 48.w,
                        height: 48.w,
                        assetPath("default_img.webp")),
                    fit: BoxFit.fill,
                  )),
          if (mSelectItem?.type != "ad")
            Positioned(
                right: 13.w,
                top: 16.w,
                child: GestureDetector(
                  onTap: () {
                    _recycleGraph();
                  },
                  child: Image.asset(
                      width: 22.w,
                      height: 22.w,
                      fit: BoxFit.fill,
                      assetPath("help_icon.webp")),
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
              top: 45.w,
              left: 101.w,
              right: 32.w,
              child: Container(
                alignment: Alignment.center,
                child: Text(
                  mSelectItem?.intro ?? "",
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
    final string = (count > 999) ? "999+" : count.toString();
    return Container(
      alignment: Alignment.center,
      height: 18.w,
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      constraints: BoxConstraints(minWidth: 30.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.w),
        border: Border.all(width: 1.w, color: Colors.white),
        color: isSelect ? const Color(0xFFF89F76) : const Color(0xFFF8BF79),
      ),
      child: Text(
        string,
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
