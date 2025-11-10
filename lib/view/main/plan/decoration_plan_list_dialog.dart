import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/decoration_list_data.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/net/api.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/main/plan/decoration_plan_modify_name_dialog.dart';
import 'package:mika/view/main/plan/decoration_plan_save_by_cover_dialog.dart';
import 'package:mika/view/main/plan/decoration_plan_unlock_dialog.dart';
import 'package:mika/view/main/plan/decoration_plan_use_dialog.dart';
import 'package:mika/view/main/plan/widgets.dart';
import 'package:mika/view/main/room.dart';
import 'package:mika/view/utils/global_utils.dart';
import 'package:mika/view/widgets/currency_widget.dart';

showDecorationPlanListDialog(Room room) {
  Get.dialog(
      DecorationPlanListDialog(
        room: room,
      ),
      barrierDismissible: true);
}

///装修方案列表弹窗
class DecorationPlanListDialog extends StatefulWidget {
  Room room;

  DecorationPlanListDialog({Key? key, required this.room}) : super(key: key);

  @override
  _DecorationPlanListDialogState createState() =>
      _DecorationPlanListDialogState();
}

class _DecorationPlanListDialogState extends State<DecorationPlanListDialog> {
  final decorationPlanList = RxList<DecorationListItems>();

  @override
  void initState() {
    super.initState();
    requestData();
  }

  requestData() {
    Api.post((client) => client.listScheme()).then((data) {
      decorationPlanList.clear();
      if (data?.items?.isNotEmpty == true) {
        data?.items?.forEach((e) {
          if (e.decorations?.isNotEmpty == true) {
            try {
              e.room = Room.fromJson(jsonDecode(e.decorations!));
            } catch (e) {
              print(e);
            }
          }
        });
        decorationPlanList.addAll(data!.items!);
      }
    }).catchError((e) {
      MyToastUtil.showFormalToast("网络出错啦");
      Get.back();
    });
  }

  ///解锁位置
  unLock(DecorationListItems item) {
    showDecorationUnlockDialog(item).then((value) {
      if (value == true) {
        decorationPlanList.refresh();
      }
      {}
    });
  }

  ///保存方案
  savePlan(DecorationListItems item) async {
    ///保存时剔除mika

    final decorationString = jsonEncode(widget.room);
    if (item.room != null) {
      ///覆盖保存
      final confirm = await showDecorationSaveBeyCoverDialog(item, widget.room);
      if (confirm != true) {
        return;
      }
    }

    ///直接保存
    Api.postWithBase((client) => client.saveScheme(item.id, decorationString))
        .then((data) {
      if (data?.code == 200) {
        MyToastUtil.showFormalToast("保存成功");
        item.decorations = decorationString;
        item.room = widget.room;
        decorationPlanList.refresh();
      } else {
        MyToastUtil.showFormalToast("保存失败");
      }
    }).catchError((e) {
      MyToastUtil.showFormalToast("网络出错啦");
      Get.back();
    });
  }

  ///使用方案
  usePlan(DecorationListItems item) {
    showDecorationUseDialog(item, widget.room).then((use) {
      if (use == true) {
        Get.back();
      }
    });
  }

  ///修改方案名称
  modifyName(DecorationListItems item) {
    showDecorationModifyDialog(item).then((name) {
      if (name != null) {
        item.name = name;
        decorationPlanList.refresh();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: 0,
            child: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                color: Colors.transparent,
              ),
            ),
          ),
          buildContent(),
          _buildGoldCount(),
        ],
      ),
    );
  }

  buildContent() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: SizedBox(
        height: 600.w,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned(
                top: 26.w,
                left: 0,
                right: 0,
                bottom: 0,
                child: Image.asset(
                    fit: BoxFit.fill,
                    centerSlice: const Rect.fromLTRB(0, 60, 375, 70),
                    assetPath("main_store_bg.png"))),
            Positioned(
                top: 0,
                right: 31.w,
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Image.asset(
                      width: 50.w,
                      height: 30.w,
                      fit: BoxFit.fill,
                      assetPath("main_store_close.webp")),
                )),
            Positioned(
                top: 50.w,
                child: Text(
                  "为该房间选择装修方案",
                  style: TextStyle(
                      fontSize: 18.sp,
                      color: const Color(0xFF7C565B),
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jcytFont),
                )),
            Positioned(
                top: 282.w,
                child: Row(
                  children: [
                    Image.asset(
                        width: 32.w,
                        height: 32.w,
                        fit: BoxFit.fill,
                        assetPath("decoration_plan_arrow_icon.webp")),
                    Text(
                      "装修方案",
                      style: TextStyle(
                          fontSize: 16.sp,
                          color: const Color(0xFF7C565B),
                          fontWeight: FontWeight.w700,
                          fontFamily: FontFamily.jcytFont),
                    ),
                    Image.asset(
                        width: 32.w,
                        height: 32.w,
                        fit: BoxFit.fill,
                        assetPath("decoration_plan_arrow_icon.webp"))
                  ],
                )),
            Positioned(top: 86.w, child: _buildPreview(widget.room)),
            Positioned(
              left: 0,
              right: 0,
              height: 240.w,
              bottom: 45.w,
              child: Obx(() => ListView.separated(
                  separatorBuilder: (context, index) {
                    return SizedBox(
                      width: 23.w,
                    );
                  },
                  padding: EdgeInsets.only(
                    left: 17.w,
                    top: 0,
                    bottom: 0,
                  ),
                  scrollDirection: Axis.horizontal,
                  itemCount: decorationPlanList.length,
                  itemBuilder: (context, index) {
                    return _buildPlanItem(
                      index,
                    );
                  })),
            ),
          ],
        ),
      ),
    );
  }

  _buildPlanItem(int index) {
    final item = decorationPlanList[index];

    return Container(
      width: 140.w,
      height: 240.w,
      key: ValueKey(item.id),
      decoration: BoxDecoration(
          color: (item.room != null)
              ? const Color(0xFFEDF7FF)
              : const Color(0xFFFFF2DD),
          borderRadius: BorderRadius.all(Radius.circular(23.w))),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          buildPreview(item),
          Positioned(bottom: 11.w, child: buildButton(item))
        ],
      ),
    );
  }

  ///创建下边的按钮状态
  buildButton(DecorationListItems item) {
    print("装修方案:buildButton :${item.isUnlock} ${item.room}  ");
    if (item.isUnlocked() != true) {
      ///锁定的状态
      return GestureDetector(
        onTap: () {
          if (fastClick()) {
            return;
          }
          if (item.type == "month") {
            Get.toNamed(Routes.fishStore,
                preventDuplicates: false, arguments: {'index': 3});
          } else {
            unLock(item);
          }
        },
        child: Container(
          width: 103.w,
          height: 39.w,
          alignment: Alignment.center,
          padding: EdgeInsets.only(
            bottom: 3.w,
          ),
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(assetPath(item.type == "month"
                      ? "phone_dialog_button_bg_pink.webp"
                      : "phone_dialog_button_bg_gray.webp")))),
          child: item.type == "month"
              ? Text(
                  "月卡专属",
                  style: TextStyle(
                      fontSize: 12.sp,
                      color: const Color(0xFF7C565B),
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jcytFont),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 3.w,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                        height: 20.w,
                        width: 20.w,
                        fit: BoxFit.fill,
                        assetPath(item.type == "fish"
                            ? "fish_icon_new.webp"
                            : "icon_diamond.webp")),
                    Text(
                      "${item.count}解锁",
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: const Color(0xFF7C565B),
                          fontWeight: FontWeight.w700,
                          fontFamily: FontFamily.jcytFont),
                    )
                  ],
                ),
        ),
      );
    }

    if (item.room != null) {
      ///已有保存方案
      return Row(
        spacing: 2.w,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {
              if (fastClick()) {
                return;
              }

              savePlan(item);
            },
            child: Image.asset(
              assetPath("decoration_plan_cover_button.webp"),
              fit: BoxFit.fill,
              width: 63.w,
              height: 36.w,
            ),
          ),
          GestureDetector(
            onTap: () {
              if (fastClick()) {
                return;
              }
              usePlan(item);
            },
            child: Container(
              width: 63.w,
              height: 36.w,
              alignment: Alignment.center,
              padding: EdgeInsets.only(
                bottom: 3.w,
              ),
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(
                          assetPath("decoration_plan_use_button.webp")))),
              child: Text(
                "使用方案",
                style: TextStyle(
                    fontSize: 11.sp,
                    color: const Color(0xFF7C565B),
                    fontWeight: FontWeight.w700,
                    fontFamily: FontFamily.jcytFont),
              ),
            ),
          ),
        ],
      );
    }

    return GestureDetector(
      onTap: () {
        if (fastClick()) {
          return;
        }
        savePlan(item);
      },
      child: Container(
          width: 103.w,
          height: 39.w,
          alignment: Alignment.center,
          padding: EdgeInsets.only(
            bottom: 3.w,
          ),
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(
                      assetPath("phone_dialog_button_bg_yellow.webp")))),
          child: Text(
            "保存方案",
            style: TextStyle(
                fontSize: 12.sp,
                color: const Color(0xFF7C565B),
                fontWeight: FontWeight.w700,
                fontFamily: FontFamily.jcytFont),
          )),
    );
  }

  buildPreview(DecorationListItems item) {
    return Positioned(
        top: 6.5.w,
        left: 6.5.w,
        right: 6.5.w,
        height: 173.w,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Image.asset(
                fit: BoxFit.fill,
                assetPath((item.room != null)
                    ? "decoration_plan_list_have_data.webp"
                    : "decoration_plan_list_no_data.webp")),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 33.w,
                alignment: Alignment.center,
                width: double.maxFinite,
                margin: EdgeInsets.all(2.5.w),
                decoration: BoxDecoration(
                    color: (item.isUnlocked() != true)
                        ? const Color(0xffEFEFEF)
                        : ((item.room != null)
                            ? const Color(0xffC1DBFB)
                            : const Color(0xffFDDAA2)),
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(23.w),
                        bottomRight: Radius.circular(23.w))),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (item.isUnlocked() == true)
                      SizedBox(
                        width: 17.w,
                        height: 17.w,
                      ),
                    Container(
                      constraints: BoxConstraints(maxWidth: 80.w),
                      child: Text(
                        "${item.name}",
                        style: TextStyle(
                            overflow: TextOverflow.ellipsis,
                            fontSize: 12.sp,
                            color: const Color(0xFF7C565B),
                            fontWeight: FontWeight.w700,
                            fontFamily: FontFamily.jcytFont),
                      ),
                    ),
                    if (item.isUnlocked() == true)
                      GestureDetector(
                        onTap: () {
                          modifyName(item);
                        },
                        child: Image.asset(
                            fit: BoxFit.fill,
                            width: 17.w,
                            height: 17.w,
                            assetPath((item.room != null)
                                ? "decoration_plan_edit_icon_blue.webp"
                                : "decoration_plan_edit_icon.webp")),
                      )
                  ],
                ),
              ),
            ),
            if (item.room == null)
              Positioned(
                  top: 101.w,
                  child: Text("空房间",
                      style: TextStyle(
                          fontSize: 11.sp,
                          color: const Color(0xFFE2BD86),
                          fontWeight: FontWeight.w500,
                          fontFamily: FontFamily.jcytFont))),
            if (item.type == "month")
              Positioned(
                  top: 3.w,
                  right: 4.w,
                  child: Image.asset(
                      fit: BoxFit.fill,
                      width: 24.w,
                      height: 24.w,
                      assetPath("decoration_plan_list_vip_icon.webp")))
          ],
        ));
  }

  _buildPreview(Room room) {
    return SizedBox(
        width: 151.w,
        height: 188.w,
        child: Container(
          padding: EdgeInsets.all(7.w),
          decoration: BoxDecoration(
            color: const Color(0xffFFF2DD),
            borderRadius: BorderRadius.circular(23.w),
          ),
          child: Container(
            padding: EdgeInsets.all((2.5).w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(23.w),
            ),
            alignment: Alignment.topCenter,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(21.w),
              child: AspectRatio(
                aspectRatio: 0.7748,
                child: Container(
                  width: 133.w,
                  alignment: Alignment.center,
                  child: RoomPreviewWidget(room),
                ),
              ),
            ),
          ),
        ));
  }

  _buildGoldCount() {
    return Positioned(
        right: 18.w,
        top: 10.w,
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
