import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/utils/utils.dart';

import '../../../../app.dart';
import '../../../../bean/act_word_list_data.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../main.dart';
import '../../../../message/message_manager.dart';
import '../../../../net/api.dart';
import '../../../../route/Routes.dart';
import '../../../../utils/Analytics.dart';
import '../../../../utils/task_utils.dart';
import 'ActWordCustomDialog.dart';

///出题方式选择界面
class ActTypeSelectPage extends StatefulWidget {
  @override
  _ActTypeSelectPageState createState() => _ActTypeSelectPageState();
}

class _ActTypeSelectPageState extends State<ActTypeSelectPage> {
  late var statusBarHeight = 0.0;
  var selectIndex = 0;

  @override
  void initState() {

    ssReportSSEEvent("tacit_perform_im",  parameters: {"page_name": "出题页"});
    super.initState();
    setState(() {
      statusBarHeight = MediaQuery.of(Get.context!).padding.top;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        padding: EdgeInsets.only(top: statusBarHeight),
        decoration: BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(assetPath("act_page_bg.webp")))),
        child: Stack(
          children: [
            Positioned(
                top: 8.w,
                left: 0,
                right: 0,
                child: Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                      width: 154.w,
                      height: 25.w,
                      fit: BoxFit.fill,
                      assetPath("act_and_guess_title_icon.webp")),
                )),
            Positioned(
                top: 4.w,
                left: 12.w,
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    padding: EdgeInsets.all(5.w),
                    child: Image.asset(
                        fit: BoxFit.fill,
                        width: 26.w,
                        height: 26.w,
                        assetPath("back_img.webp")),
                  ),
                )),
            Positioned(
                top: 60.w,
                left: 16.w,
                right: 16.w,
                child: Image.asset(
                    width: 343.w,
                    height: 154.w,
                    fit: BoxFit.fill,
                    assetPath("act_type_card_3_bg.webp"))),
            Positioned(
                top: 50.w,
                right: 28.w,
                child: Image.asset(
                    width: 58.w,
                    height: 58.w,
                    assetPath("act_type_indicator2.webp"))),
            Positioned(
                top: 105.w,
                right: 74.w,
                left: 74,
                child: Container(
                  width: 227.w,
                  height: 80.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image:
                              AssetImage(assetPath("act_type_title_bg.webp")))),
                  child: Text("请选择出题方式",
                      style: TextStyle(
                          color: ColorUtil.color_7C565B,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          fontFamily: FontFamily.jcytFont)),
                )),
            Positioned(
                top: 106.w,
                left: 43.w,
                child: Image.asset(
                    width: 61.w, height: 61.w, assetPath("act_type_box.webp"))),
            Positioned(
                top: 210.w,
                left: 16.w,
                right: 16.w,
                child: Image.asset(
                    fit: BoxFit.fill,
                    width: 343.w,
                    height: 391.w,
                    assetPath("act_type_card_2_bg.webp"))),
            Positioned(
                top: 190.w,
                left: 60.w,
                child: Image.asset(
                    width: 40.w,
                    fit: BoxFit.fill,
                    height: 40.w,
                    assetPath("act_type_indicator.webp"))),
            Positioned(
                top: 190.w,
                right: 60.w,
                child: Image.asset(
                    width: 40.w,
                    height: 40.w,
                    fit: BoxFit.fill,
                    assetPath("act_type_indicator.webp"))),
            Positioned(
                top: 292.w,
                left: 52.w,
                right: 52.w,
                child: Column(
                  spacing: 11.w,
                  children: [
                    _buildItem(0, "自选题目"),
                    _buildItem(1, "自定义题目"),
                    _buildItem(2, "随机题目"),
                  ],
                )),
            Positioned(
                left: 38.w, right: 38.w, bottom: 48.w, child: buildSetButton())
          ],
        ),
      ),
    );
  }

  /// 出题按钮
  Widget buildSetButton() {
    return GestureDetector(
      child: Container(
        width: double.infinity,
        height: 54.w,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/jc_yes.webp'),
            fit: BoxFit.fill,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          '确认',
          style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: ColorUtil.color_7C565B),
        ),
      ),
      onTap: () {
        ///跳转
        switch (selectIndex) {
          case 0:
            Get.toNamed(Routes.actAndGuessWordSelect)?.then((value) {
              if (value is ActWordItems) {
                createActAndPerform(value.title, value.id);
              }
            });
            break;
          case 1:
            Get.dialog(
              Material(
                color: Colors.transparent,
                child: ActWordCustomDialog(),
              ),
              barrierDismissible: true,
              useSafeArea: false,
              transitionDuration: const Duration(milliseconds: 200),
              transitionCurve: Curves.easeIn,
              barrierColor: Get.theme.dialogTheme.backgroundColor,
            ).then((value) {
              if (value is String && value.isNotEmpty) {
                createActAndPerform(value, null);
              }
            });
            break;
          case 2:
            requestWords();
            break;
        }
      },
    );
  }

  requestWords() async {
    var data = await Api.post((client) => client.actWordList(1));
    final word = data?.items?.firstOrNull?.title;
    final id = data?.items?.firstOrNull?.id;
    if (word?.isNotEmpty == true || id != null) {
      createActAndPerform(word!, id);
    } else {
      MyToastUtil.showFormalToast("出题失败，请稍后再试");
    }
  }

  createActAndPerform(String word, int? questionId) async {
    try {
      final result = await Api.post(
          (client) => client.actConfirm(word, questionId: questionId),
          isShowDialog: true,
          test: true);
      final roomId = result?.id ?? 0;
      if (roomId > 0) {
        finishTask("tacit_perform");

        ssReportSSEEvent("tacit_perform_suc",  parameters: {"name": word});
        MessageManager.syncStatusMessage(
            MessageManager.MESSAGE_ACT_AND_GUESS_SET);
        App.eventBus.fire(RefreshTacitEvent());
        App.eventBus.fire(PerformancePageRefreshEvent());
        globalStoreData.performUnreadNum.value = 0;
        final data = await Api.post((client) {
          return client.tacitPerformDetail(roomId);
        });
        if (data != null) {
          Get.offNamed(
            Routes.actAndGuess,
            arguments: data,
            parameters: {
              "showStart": "true",
            },
          );
        }
      } else {
        MyToastUtil.showFormalToast("出题失败，请稍后再试");
      }
    } catch (e) {
      MyToastUtil.showFormalToast("出题失败，请稍后再试");
    }
  }

  _buildItem(int index, String word) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectIndex = index;
        });
      },
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        height: 70.h,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(selectIndex == index
                ? 'assets/images/slices_y.png'
                : 'assets/images/act_item_bg_unselect.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Text(
          word,
          style: TextStyle(fontSize: 14.sp, color: ColorUtil.color_7C565B),
        ),
      ),
    );
  }
}
