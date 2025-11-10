import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/other_info.dart';
import 'package:mika/main.dart';
import 'package:mika/utils/utils.dart';

Future showHomeMatchedHistoryListDialog(List<Histories> histories) {
  return Get.dialog(HomeMatchedHistoryListDialog(histories),
      barrierDismissible: true);
}

///多条数据恢复
class HomeMatchedHistoryListDialog extends StatefulWidget {
  List<Histories> histories;

  HomeMatchedHistoryListDialog(this.histories, {Key? key}) : super(key: key);

  @override
  _HomeMatchedHistoryListDialogState createState() =>
      _HomeMatchedHistoryListDialogState();
}

class _HomeMatchedHistoryListDialogState
    extends State<HomeMatchedHistoryListDialog> {
  Histories? mSelectItem;
  int selectIndex = 0;
  int money = 3;

  @override
  void initState() {
    super.initState();
    final config = globalStoreData.globalConfig.value?.restoreOrderConfig;
    if (widget.histories.length > 1) {
      for (int i = 0; i < widget.histories.length; i++) {
        widget.histories[i].name = "回忆${i + 1}";
      }
    }

    if (config != null) {
      money = Platform.isIOS ? (config.iosMoney) : config.money;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: EdgeInsets.only(
          left: 12.w,
        ),
        width: 363.w,
        height: 642.w,
        decoration: const BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage('assets/images/match_history_bg.webp'),
            )),
        child: Stack(alignment: Alignment.topCenter, children: [
          Positioned(
            top: 20.w,
            right: 29.w,
            child: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Image.asset(
                'assets/images/login_dialog_one_close.png',
                width: 25.w,
                height: 25.w,
              ),
            ),
          ),
          Positioned(
            bottom: 43.w,
            child: GestureDetector(
              onTap: () {
                Get.back(result: mSelectItem);
              },
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    (mSelectItem != null)
                        ? "assets/images/match_history_button_pink.webp"
                        : 'assets/images/match_history_button_gray.webp',
                    width: 190.w,
                    height: 53.w,
                  ),
                  Text(
                    "¥${money}",
                    style: TextStyle(
                        color: const Color(0xFF7E585C),
                        fontSize: 22.sp,
                        fontFamily: FontFamily.jnbbhFont,
                        fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),

          ///列表
          Positioned(
              top: 79.w,
              bottom: 116.w,
              left: 19.w,
              right: 31.w,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.w),
                child: ListView.builder(
                    itemCount: widget.histories.length,
                    itemBuilder: (context, index) {
                      return _buildListItem(index);
                    }),
              )),
          if (mSelectItem != null)
            Positioned(
              bottom: 78.w,
              left: 95.w,
              child: Image.asset(
                assetPath("match_history_button_indicator.webp"),
                fit: BoxFit.fill,
                width: 25.w,
                height: 28.w,
              ),
            ),
          if (mSelectItem != null)
            Positioned(
              bottom: 41.w,
              right: 70.w,
              child: Transform(
                transform: Matrix4.identity()..scale(-1.0, 1.0),
                child: Image.asset(
                  assetPath("match_history_button_indicator.webp"),
                  fit: BoxFit.fill,
                  width: 25.w,
                  height: 28.w,
                ),
              ),
            ),
        ]),
      ),
    );
  }

  _buildListItem(int index) {
    final item = widget.histories[index];
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        GestureDetector(
            onTap: () {
              setState(() {
                mSelectItem = item;
                selectIndex = index;
              });
            },
            child: Container(
              margin: EdgeInsets.only(
                  top: 10.w, bottom: 10.w, left: 10.w, right: 10.w),
              height: 164.w,
              padding: EdgeInsets.only(left: 6.w, right: 6.w, top: 20.w),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(21.w),
                  border: Border.all(
                      color: (mSelectItem == item)
                          ? const Color(0xFFA3D975)
                          : Colors.white,
                      width: 6.w),
                  boxShadow: [
                    if (mSelectItem != item)
                      const BoxShadow(
                        color: Color(0x14000000),
                        offset: Offset(0, 3),
                      )
                  ]),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 9.w,
                    children: [
                      _buildInfoItem(
                          "领证时间:${(item.startTime?.substring(0, 10)?.replaceAll("-", ".")) ?? ""}",
                          (mSelectItem == item)),
                      _buildInfoItem(
                          "砖石x${item.stones ?? 0}", (mSelectItem == item),
                          icon:
                              "assets/images/gain_rewards_dialog_diamond.webp"),
                      _buildInfoItem("家具x:${item.funitureCount ?? 0}",
                          (mSelectItem == item),
                          icon:
                              "assets/images/match_history_icon_furniture.webp")
                    ],
                  ),
                  Spacer(),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 9.w,
                    children: [
                      _buildInfoItem(
                          "绝交时间:${(item.lastDay?.substring(0, 10)?.replaceAll("-", ".")) ?? ""}",
                          (mSelectItem == item)),
                      _buildInfoItem(
                          "小鱼干x${item.fish ?? 0}", (mSelectItem == item),
                          icon: "assets/images/fish_icon_new.webp"),
                      _buildInfoItem(
                          "房间x${item.room ?? 0}", (mSelectItem == item),
                          icon: "assets/images/match_history_icon_room.webp")
                    ],
                  )
                ],
              ),
            )),
        Container(
          width: 87.w,
          height: 34.w,
          alignment: Alignment.center,
          padding: EdgeInsets.only(top: 6.w, left: 3.w),
          decoration: const BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.fill,
                  image:
                      AssetImage('assets/images/match_history_title_bg.webp'))),
          child: Text(
            item.name ?? "回忆",
            style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                fontFamily: FontFamily.jcytFont,
                color: const Color(0xFFAC3C37)),
          ),
        ),
        if (mSelectItem == item)
          Positioned(
              right: 1.w,
              bottom: 0,
              child: Image.asset(
                  width: 41.w,
                  height: 41.w,
                  fit: BoxFit.fill,
                  assetPath("match_history_icon_selected.webp"))),
        if (mSelectItem == item)
          Positioned(
              left: 6.w,
              top: 0.w,
              child: Image.asset(
                  width: 53.w,
                  height: 38.w,
                  fit: BoxFit.fill,
                  assetPath("match_history_star.webp")))
      ],
    );
  }

  _buildInfoItem(String info, bool selected, {String? icon}) {
    return Container(
      width: 129.w,
      height: 31.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color: (selected) ? const Color(0xFFFFEFF1) : const Color(0xFFF8F7F7),
          borderRadius: BorderRadius.circular(16.w)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 5.w,
        children: [
          if (icon != null)
            Image.asset(
              icon,
              width: 20.w,
              height: 20.w,
              fit: BoxFit.fill,
            ),
          Text(
            info,
            style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w700,
                fontFamily: FontFamily.jcytFont,
                color: const Color(0xFF845D5B)),
          )
        ],
      ),
    );
  }
}
