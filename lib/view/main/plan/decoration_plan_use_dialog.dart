import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/decoration_list_data.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/collection_extention.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/main/plan/widgets.dart';
import 'package:mika/view/main/room.dart';
import 'package:mika/view/utils/global_utils.dart';
import 'package:mika/view/widgets/currency_widget.dart';

Future showDecorationUseDialog(DecorationListItems item, Room room) {
  return Get.dialog(DecorationPlanUseDialog(item: item, room: room),
      barrierDismissible: true);
}

///使用装修方案
class DecorationPlanUseDialog extends StatefulWidget {
  DecorationListItems item;
  Room room;

  DecorationPlanUseDialog({Key? key, required this.item, required this.room})
      : super(key: key);

  @override
  _DecorationPlanUseDialogState createState() =>
      _DecorationPlanUseDialogState();
}

class _DecorationPlanUseDialogState extends State<DecorationPlanUseDialog> {
  String desc = "";
  int replaceRoomId = 0;

  @override
  void initState() {
    super.initState();
    replaceRoomId = widget.room.id;
    calculateData();
  }

  final mOutCountFurniture = RxList<RoomWrapper>();

  ///如果替换后新的装修配置
  final newRoom = <Room>[];

  calculateData() {
    final allFurniture = globalStoreData.mUserInfoState.mAllFurniture;
    final allRoom = globalStoreData.mUserInfoState.mDecorationData.value;

    ///超出使用个数的家具
    final outCountFurniture = <RoomWrapper>[];

    final newAllFurniture = <Furniture>[];
    if (widget.item.room?.roles != null) {
      newAllFurniture.addAll(widget.item.room!.roles);
    }
    allRoom.forEach((element) {
      if (element.id == widget.room!.id) {
        ///复制一个对象
        final string = jsonEncode(widget.item.room!);
        final room = Room.fromJson(jsonDecode(string));
        room.id = widget.room.id;
        room.sort = widget.room.sort;
        newRoom.add(room);
      } else {
        newRoom.add(element);
        newAllFurniture.addAll(element.roles);
      }
    });
    final userCount = newAllFurniture.count((e) => e.id);
    userCount.entries.forEach((MapEntry<int, int> entry) {
      final furniture = allFurniture.firstWhereOrNull((e) => e.id == entry.key);

      ///只有2：家具 3：地毯 6：墙饰 需要转移
      if (furniture != null &&
          (furniture.count < entry.value) &&
          furniture.canTrans()) {
        outCountFurniture
            .add(RoomWrapper(furniture, furniture.count, entry.value));
      }
    });

    String word = "";
    outCountFurniture.forEach((e) {
      word += "${e.roles.name}${(e.useCount - e.count)}  ";
    });
    setState(() {
      desc = word;
    });
    mOutCountFurniture.addAll(outCountFurniture);
  }

  ///@param trans 是否移除其他房间的重复家具
  confirm(bool trans) {
    if (!trans) {
      final roles = <Furniture>[...widget.item.room!.roles];
      mOutCountFurniture.forEach((furniture) {
        ///需要被移除的此类家具个数
        final needRemoveCount = furniture.useCount - furniture.count;
        if (needRemoveCount > 0) {
          final needRemoveRoles = roles
              .where((e) => e.id == furniture.roles.id)
              .take(needRemoveCount);
          roles.removeWhere((e) => needRemoveRoles.contains(e));
        }
      });
      newRoom.firstWhereOrNull((e) => e.id == widget.room.id)?.roles = roles;

      Get.find<UserManager>().mSceneHelper.setNewRooms(newRoom);
      MyToastUtil.showFormalToast("应用成功");
      Get.back(result: true);
    } else {
      final roles = <Furniture>[];
      newRoom.forEach((element) {
        if (element.id != widget.room.id) {
          roles.addAll(element.roles);
        }
      });

      mOutCountFurniture.forEach((furniture) {
        ///需要被移除的此类家具个数
        final needRemoveCount = furniture.useCount - furniture.count;
        if (needRemoveCount > 0) {
          final needRemoveRoles1 = roles.where((e) {
            return (e.id == furniture.roles.id);
          });

          final needRemoveRoles = needRemoveRoles1.take(needRemoveCount);
          newRoom.forEach((element) {
            if (element.id != widget.room.id) {
              element.roles.removeWhere((e) {
                return needRemoveRoles.contains(e);
              });
            }
          });
        }
      });
      Get.find<UserManager>().mSceneHelper.setNewRooms(newRoom);
      MyToastUtil.showFormalToast("应用成功");
      Get.back(result: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        children: [
          buildContent(),
          _buildGoldCount(),
        ],
      ),
    );
  }

  _buildPreview(Room room, bool newPlan) {
    return SizedBox(
        width: 122.w,
        height: 168.w,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xffEFBD6E), width: 2.w),
            borderRadius: BorderRadius.circular(23.w),
          ),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(21.w),
                child: AspectRatio(
                  aspectRatio: 0.7748,
                  child: Container(
                    width: 122.w,
                    child: RoomPreviewWidget(room),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: 33.w,
                  alignment: Alignment.center,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                      color: const Color(0xffF8D08F),
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(21.w),
                          bottomRight: Radius.circular(21.w))),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        newPlan ? "新" : "旧",
                        style: TextStyle(
                            fontSize: 16.sp,
                            height: 1,
                            color: const Color(0xFF7C565B),
                            fontWeight: FontWeight.w700,
                            fontFamily: FontFamily.jcytFont),
                      ),
                      Text(
                        "方案",
                        style: TextStyle(
                            height: 1,
                            fontSize: 12.sp,
                            color: const Color(0xFF7C565B),
                            fontWeight: FontWeight.w700,
                            fontFamily: FontFamily.jcytFont),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  buildContent() {
    return Align(
      alignment: Alignment.center,
      child: SizedBox(
        width: 331.w,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned(
                top: 0,
                left: 0,
                right: 0,
                bottom: 0,
                child: Image.asset(
                    fit: BoxFit.fill, assetPath("idcar_dialog_bg.png"))),
            Container(
              padding: EdgeInsets.only(
                  left: 23.w, right: 23.w, top: 84.w, bottom: 37.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 285.w,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: _buildPreview(widget.room, false),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: _buildPreview(widget.item.room!, true),
                        ),
                        Image.asset(
                            width: 62.w,
                            height: 62.w,
                            fit: BoxFit.fill,
                            assetPath("decoration_plan_arrow_l2r_icon.webp")),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: (desc.isNotEmpty == true) ? 20.w : 24.w,
                  ),
                  (desc.isNotEmpty == true)
                      ? Text(
                          "以下家具已应用到其他房间是否转移至该房间？",
                          style: TextStyle(
                              fontSize: 12.sp,
                              height: 1,
                              color: const Color(0xFF845D5B),
                              fontWeight: FontWeight.w700,
                              fontFamily: FontFamily.jcytFont),
                        )
                      : Text(
                          "确定让该房间使用该方案吗？",
                          style: TextStyle(
                              fontSize: 14.sp,
                              height: 1,
                              color: const Color(0xFF845D5B),
                              fontWeight: FontWeight.w700,
                              fontFamily: FontFamily.jcytFont),
                        ),
                  if (desc.isNotEmpty == true)
                    Container(
                      width: 285.w,
                      height: 90.w,
                      padding: EdgeInsets.only(
                          left: 26.w, right: 26.w, top: 16.w, bottom: 16.w),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22.w),
                          border: Border.all(
                              color: const Color(0xffFFDCB2), width: 2.w)),
                      margin: EdgeInsets.only(top: 9.w, bottom: 9.w),
                      child: SingleChildScrollView(
                        child: Text("${desc}",
                            style: TextStyle(
                                fontSize: 12.sp,
                                color: const Color(0xFF977676),
                                fontWeight: FontWeight.w500,
                                fontFamily: FontFamily.jcytFont)),
                      ),
                    ),
                  SizedBox(
                    height: (desc.isNotEmpty == true) ? 20.w : 24.w,
                  ),
                  Row(
                    spacing: 27.w,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (fastClick()) {
                            return;
                          }
                          if (desc.isNotEmpty != true) {
                            Get.back();
                            return;
                          }
                          confirm(false);
                        },
                        child: Container(
                          width: 111.w,
                          height: 44.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage(
                                    assetPath("middle_button_bg_gray.webp"))),
                          ),
                          child: Text(
                            (desc.isNotEmpty == true) ? "不转移并使用" : "取消",
                            style: TextStyle(
                                fontSize: 14.sp,
                                color: const Color(0xFF7C565B),
                                fontWeight: FontWeight.w700,
                                fontFamily: FontFamily.jcytFont),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (fastClick()) {
                            return;
                          }
                          confirm(true);
                        },
                        child: Container(
                          width: 111.w,
                          height: 44.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage(
                                    assetPath("middle_button_bg_yellow.webp"))),
                          ),
                          child: Text(
                            (desc.isNotEmpty == true) ? "转移并使用" : "使用方案",
                            style: TextStyle(
                                fontSize: 14.sp,
                                color: const Color(0xFF7C565B),
                                fontWeight: FontWeight.w700,
                                fontFamily: FontFamily.jcytFont),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
            Positioned(
                top: 20.w,
                left: 55.w,
                child: Image.asset(
                    width: 198.w,
                    height: 40.w,
                    fit: BoxFit.fill,
                    assetPath("decoration_unlock_title_bg.webp"))),
            Positioned(
                top: 21.w,
                right: 18.w,
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Image.asset(
                      width: 25.w,
                      height: 25.w,
                      fit: BoxFit.fill,
                      assetPath("login_dialog_one_close.png")),
                )),
            Positioned(
                top: 26.w,
                child: Text(
                  "使用装修方案",
                  style: TextStyle(
                      fontSize: 22.sp,
                      height: 1,
                      color: const Color(0xFF845D5B),
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jnbbhFont),
                )),
          ],
        ),
      ),
    );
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
                Get.toNamed(Routes.fishStore,
                    preventDuplicates: false, arguments: {"index": 1});
              },
              child: DiamondWidget(),
            )
          ],
        ));
  }
}

class RoomWrapper {
  RoomWrapper(this.roles, this.count, this.useCount);

  Furniture roles;
  int count;
  int useCount;
}
