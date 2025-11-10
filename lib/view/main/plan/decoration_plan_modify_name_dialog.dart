import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/decoration_list_data.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/net/api.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/utils/text_input_limit.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/widgets/currency_widget.dart';

Future showDecorationModifyDialog(DecorationListItems item) {
  return Get.dialog(DecorationPlanModifyNameDialog(
    item: item,
  ));
}

///修改方案名称
class DecorationPlanModifyNameDialog extends StatefulWidget {
  DecorationListItems item;

  DecorationPlanModifyNameDialog({Key? key, required this.item})
      : super(key: key);

  @override
  _DecorationPlanModifyNameDialogState createState() =>
      _DecorationPlanModifyNameDialogState();
}

class _DecorationPlanModifyNameDialogState
    extends State<DecorationPlanModifyNameDialog> {
  int count = 0;

  late final TextEditingController topicInputController;
  late final FocusNode topicInputFocusNode;

  @override
  void initState() {
    super.initState();

    topicInputController = TextEditingController();
    topicInputFocusNode = FocusNode();
  }

  confirmModify() {
    final name = topicInputController.text;
    if (name.isEmpty) {
      MyToastUtil.showFormalToast("请填写方案名称");
      return;
    }
    Api.postWithBase((client) => client.updateSchemeName(widget.item.id, name))
        .then((data) {
      if (data?.code == 200) {
        MyToastUtil.showFormalToast("修改成功");
        Get.back(result: name);
      } else {
        MyToastUtil.showFormalToast("修改失败");
      }
    }).catchError((e) {
      MyToastUtil.showFormalToast("修改失败");
      Get.back();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          GestureDetector(
            onTap: () {
              if (topicInputFocusNode.hasFocus) {
                topicInputFocusNode.unfocus();
                return;
              }
              Get.back();
            }, child: Container(color: Colors.transparent,),),
          buildContent(),
          _buildGoldCount(),
        ],
      ),
    );
  }

  buildContent() {
    return Align(
      alignment: Alignment.center,
      child: SizedBox(
        width: 310.w,
        height: 272.w,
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
                top: 26.w,
                child: Text(
                  "修改方案名称",
                  style: TextStyle(
                      fontSize: 22.sp,
                      height: 1,
                      color: const Color(0xFF845D5B),
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jnbbhFont),
                )),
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
                top: 73.w,
                child: Text(
                  "确定修改${widget.item.name}的名称吗？",
                  style: TextStyle(
                      fontSize: 14.sp,
                      height: 1,
                      color: const Color(0xFF845D5B),
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jcytFont),
                )),

            ///输入
            Positioned(
                top: 121.w,
                left: 32.w,
                right: 32.w,
                child: Container(
                  height: 41.w,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.fill,
                        image: AssetImage(assetPath("exchange_input.png"))),
                  ),
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Positioned(
                        left: 18.w,
                        right: 50.w,
                        child: TextField(
                            autofocus: true,
                            controller: topicInputController,
                            focusNode: topicInputFocusNode,
                            textAlign: TextAlign.left,
                            style: TextStyle(
                                height: 1,
                                fontSize: 14.sp, color: ColorUtil.color_7C565B),
                            decoration: InputDecoration(
                              counterText: "",
                              hintText: "填写方案名称",
                              hintStyle: TextStyle(
                                  height: 1,
                                  fontSize: 14.sp, color: ColorUtil.color_7C565B
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                            ),
                            inputFormatters: [LengthFormatter(6)],
                            onChanged: (value) {
                              setState(() {
                                count = value.isNotEmpty
                                    ? value.characters.length
                                    : 0;
                              });
                            }),
                      ),
                      Positioned(
                          right: 20.w,
                          child: Text("${count} / 6",
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: const Color(0x807C565B),
                                fontWeight: FontWeight.w500,
                              ))),
                    ],
                  ),
                )),

            // Positioned(
            //     left: 30.w,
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
                    confirmModify();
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
                      "确认修改",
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
