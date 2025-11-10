import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/decoration_list_data.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/main/plan/widgets.dart';
import 'package:mika/view/main/room.dart';
import 'package:mika/view/widgets/currency_widget.dart';

Future showDecorationSaveBeyCoverDialog(DecorationListItems item, Room room) {
  return Get.dialog(DecorationSaveByCoverDialog(item: item, room: room),barrierDismissible:  true);
}

///覆盖保存装修数据
class DecorationSaveByCoverDialog extends StatefulWidget {
  DecorationListItems item;
  Room room;

  DecorationSaveByCoverDialog(
      {Key? key, required this.item, required this.room})
      : super(key: key);

  @override
  _DecorationSaveByCoverDialogState createState() =>
      _DecorationSaveByCoverDialogState();
}

class _DecorationSaveByCoverDialogState
    extends State<DecorationSaveByCoverDialog> {
  @override
  void initState() {
    super.initState();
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
        width: 126.w,
        height: 172.w,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xffEFBD6E), width: 2.w),
            borderRadius: BorderRadius.circular(23.w),
          ),
          child:
        Stack(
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
        ),));
  }

  buildContent() {
    return Align(
      alignment: Alignment.center,
      child: SizedBox(
        width: 331.w,
        height: 400.w,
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
                  "覆盖装修方案",
                  style: TextStyle(
                      fontSize: 22.sp,
                      height: 1,
                      color: const Color(0xFF845D5B),
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jnbbhFont),
                )),
            Positioned(
                top: 82.w,
                height: 168.w,
                left: 23.w,
                right: 23.w,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: _buildPreview(widget.item.room!, false),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: _buildPreview(widget.room, true),
                    ),
                    Image.asset(
                        width: 62.w,
                        height: 62.w,
                        fit: BoxFit.fill,
                        assetPath("decoration_plan_arrow_l2r_icon.webp")),
                  ],
                )),
            Positioned(
                bottom: 107.w,
                child: Text(
                  "确定覆盖保存装修${widget.item.name}吗？",
                  style: TextStyle(
                      fontSize: 14.sp,
                      height: 1,
                      color: const Color(0xFF845D5B),
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jcytFont),
                )),
            // Positioned(
            //     left: 41.w,
            //     width: 111.w,
            //     height: 44.w,
            //     bottom: 35.w,
            //     child: GestureDetector(
            //       onTap: () {
            //         Get.back();
            //       },
            //       child: Container(
            //         alignment: Alignment.center,
            //         decoration: BoxDecoration(
            //           image: DecorationImage(
            //               fit: BoxFit.fill,
            //               image: AssetImage(
            //                   assetPath("middle_button_bg_gray.webp"))),
            //         ),
            //         child: Text(
            //           "取消",
            //           style: TextStyle(
            //               fontSize: 14.sp,
            //               color: const Color(0xFF7C565B),
            //               fontWeight: FontWeight.w700,
            //               fontFamily: FontFamily.jcytFont),
            //         ),
            //       ),
            //     )),
            Positioned(
                width: 111.w,
                height: 44.w,
                bottom: 35.w,
                child: GestureDetector(
                  onTap: () {
                    Get.back(result: true);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage(
                              assetPath("middle_button_bg_yellow.webp"))),
                    ),
                    child: Text(
                      "覆盖保存",
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFF7C565B),
                          fontWeight: FontWeight.w700,
                          fontFamily: FontFamily.jcytFont),
                    ),
                  ),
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
                Get.toNamed(Routes.fishStore, preventDuplicates: false);
              },
              child: DiamondWidget(),
            )
          ],
        ));
  }
}
