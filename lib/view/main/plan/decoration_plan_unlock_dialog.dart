import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/decoration_list_data.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/net/api.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/widgets/currency_widget.dart';

Future showDecorationUnlockDialog(DecorationListItems item) {
  return Get.dialog(
      DecorationPlanUnlockDialog(
        item: item,
      ),
      barrierDismissible: true);
}

///解锁装修方案
class DecorationPlanUnlockDialog extends StatefulWidget {
  DecorationListItems item;

  DecorationPlanUnlockDialog({Key? key, required this.item}) : super(key: key);

  @override
  _DecorationPlanUnlockDialogState createState() =>
      _DecorationPlanUnlockDialogState();
}

class _DecorationPlanUnlockDialogState
    extends State<DecorationPlanUnlockDialog> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          buildContent(),
          _buildGoldCount(),
        ],
      ),
    );
  }

  unLockRoom() {
    if (widget.item.type == "fish" &&
        globalStoreData.fishCount.value < (widget.item.count ?? 0)) {
      MyToastUtil.showFormalToast("你的小鱼干不够呦，快去打工赚钱吧");
      return;
    }
    if (widget.item.type == "stone" &&
        (globalStoreData.mProperty.value?.stones ?? 0) <
            (widget.item.count ?? 0)) {
      MyToastUtil.showFormalToast("你的钻石不够呦，快去打工赚钱吧");
      return;
    }

    ///直接保存
    Api.postWithBase((client) => client.unlockScheme(widget.item.id))
        .then((data) {
      if (data?.code == 200) {
        MyToastUtil.showFormalToast("解锁成功");
        widget.item.isUnlock = true;
        MessageManager.syncStatusMessage(
            MessageManager.MESSAGE_FRESH_FISH_COUNT);
        Get.find<UserManager>().modifyProperty(
            fish: data?.data?.fish ?? 0, stones: data?.data?.stones ?? 0);
        Get.back(result: true);
      } else {
        MyToastUtil.showFormalToast("解锁失败");
      }
    }).catchError((e) {
      MyToastUtil.showFormalToast("解锁失败");
    });
  }

  buildContent() {
    return Align(
      alignment: Alignment.center,
      child: SizedBox(
        width: 314.w,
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
                left: 48.w,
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
                  "解锁装修方案",
                  style: TextStyle(
                      fontSize: 22.sp,
                      height: 1,
                      color: const Color(0xFF845D5B),
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jnbbhFont),
                )),
            Positioned(
                top: 84.w,
                height: 168.w,
                left: 96.w,
                right: 96.w,
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Container(
                      height: 168.w,
                      decoration: BoxDecoration(
                        color: const Color(0xffF5F5F5),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0xffFFEAC3),
                            blurRadius: 15.0,
                          )
                        ],
                        border: Border.all(
                            color: const Color(0xffFFDCB2), width: 2.w),
                        borderRadius: BorderRadius.circular(23.w),
                      ),
                      child: Image.asset(
                          fit: BoxFit.fill,
                          assetPath("decoration_plan_list_no_data.webp")),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 33.w,
                        alignment: Alignment.center,
                        width: double.maxFinite,
                        margin: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                            color: const Color(0xffEFEFEF),
                            borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(23.w),
                                bottomRight: Radius.circular(23.w))),
                        child: Text(
                          "${widget.item.name}",
                          style: TextStyle(
                              fontSize: 12.sp,
                              color: const Color(0xFF7C565B),
                              fontWeight: FontWeight.w700,
                              fontFamily: FontFamily.jcytFont),
                        ),
                      ),
                    ),
                    Positioned(
                        top: 101.w,
                        child: Text("空房间",
                            style: TextStyle(
                                fontSize: 11.sp,
                                color: const Color(0xFFE2BD86),
                                fontWeight: FontWeight.w500,
                                fontFamily: FontFamily.jcytFont))),
                  ],
                )),
            Positioned(
                bottom: 107.w,
                child: Text(
                  "确定为你们的房子解锁装修${widget.item.name}吗？",
                  style: TextStyle(
                      fontSize: 14.sp,
                      height: 1,
                      color: const Color(0xFF845D5B),
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jcytFont),
                )),
            Positioned(
                left: 55.w,
                right: 55.w,
                height: 44.w,
                bottom: 36.w,
                child: GestureDetector(
                  onTap: () {
                    unLockRoom();
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage(
                              assetPath("sign_success_button_bg.png"))),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 3.w,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                            height: 20.w,
                            width: 20.w,
                            fit: BoxFit.fill,
                            assetPath(widget.item.type == "fish"
                                ? "fish_icon_new.webp"
                                : "icon_diamond.webp")),
                        Text(
                          "${widget.item.count}解锁",
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: const Color(0xFF7C565B),
                              fontWeight: FontWeight.w700,
                              fontFamily: FontFamily.jcytFont),
                        ),
                        SizedBox(
                          width: 20.w,
                        )
                      ],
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
