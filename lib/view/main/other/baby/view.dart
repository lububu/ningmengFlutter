import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/bean/baby_task_bean.dart';
import 'package:mika/utils/image_file_util.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';
import 'logic.dart';
import 'number_roll_counter.dart';
import 'state.dart';

class BabyPage extends StatefulWidget {
  const BabyPage({Key? key}) : super(key: key);

  @override
  State<BabyPage> createState() => _BabyPageState();
}

///婴儿孵化阶段页面
class _BabyPageState extends State<BabyPage>
    with SingleTickerProviderStateMixin {
  _BabyPageState({Key? key});

  final BabyLogic logic = Get.put(BabyLogic());
  final BabyState state = Get.find<BabyLogic>().state;
  ui.Image? image;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 200), () {
        state.showList.value = true;
      });
    });
    createImageFromBytes();
  }

  ///创建一个一像素图片去替换某个元素，以达到隐藏某个元素
  createImageFromBytes() async {
    ui.Image img = await ImageFileUtil.createOnePixelTransparentImage();
    setState(() {
      image = img;
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtil.color_F9F7F5,
      body: Obx(() => Stack(
            fit: StackFit.expand,
            children: [
              LottieBuilder.asset(
                "assets/lottie/fish/data.json",
                repeat: true,
              ),
              Positioned(
                  left: 10.w,
                  top: 3.w + state.statusBarHeight.value,
                  child: GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      padding: EdgeInsets.all(6.w),
                      child: Image.asset(assetPath("appbar_back.png")),
                    ),
                  )),
              Positioned(
                  left: 40.w,
                  right: 29.w,
                  height: 164.w,
                  top: 9.w + state.statusBarHeight.value,
                  child: Stack(
                    children: [
                      Image.asset(
                        assetPath("baby_top_bg.webp"),
                        width: double.infinity,
                        fit: BoxFit.fill,
                      ),
                      Positioned(
                        left: 28.w,
                        right: 20.w,
                        top: 50.w,
                        child: Obx(() => Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  alignment: Alignment.center,
                                  width: 66.w,
                                  child: NumberRollCounter(
                                    num: state.surplusHour.value,
                                  ),
                                ),
                                SizedBox(
                                  width: 25.w,
                                  child: const Text(
                                    textAlign: TextAlign.center,
                                    ":",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 29,
                                        fontFamily: FontFamily.jcytFont,
                                        color: ColorUtil.color_BC935D),
                                  ),
                                ),
                                SizedBox(
                                  width: 66.w,
                                  child: NumberRollCounter(
                                    num: state.surplusMin.value,
                                  ),
                                ),
                                SizedBox(
                                  width: 30.w,
                                  child: const Text(
                                    textAlign: TextAlign.center,
                                    ":",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 29,
                                        fontFamily: FontFamily.jcytFont,
                                        color: ColorUtil.color_BC935D),
                                  ),
                                ),
                                SizedBox(
                                  width: 60.w,
                                  child: NumberRollCounter(
                                    num: state.surplusSeconds.value,
                                  ),
                                )
                              ],
                            )),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 31.w,
                        child: const Text(
                          textAlign: TextAlign.center,
                          "倒计时结束后小Mika进入幼儿期",
                          style:
                              TextStyle(fontSize: 12, color: Color(0xFFD2923E)),
                        ),
                      )
                    ],
                  )),
              AnimatedPositioned(
                bottom: state.showList.value ? 500.w : 350.w,
                duration: const Duration(milliseconds: 300),
                left: 0,
                right: 0,
                child: Container(
                  alignment: Alignment.center,
                  child: Stack(
                    children: [
                      Container(
                        width: 271.w,
                        margin: EdgeInsets.only(bottom: 11.w, top: 7),
                        alignment: Alignment.center,
                        padding: EdgeInsets.only(
                            top: 25.w, left: 20.w, right: 20.w, bottom: 25.w),
                        decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(assetPath("baby_tips_bg.webp")),
                              fit: BoxFit.fill),
                        ),
                        child: Text(
                          textAlign: TextAlign.start,
                          "${state.tipsWord.value}",
                          style: const TextStyle(
                              fontSize: 12, color: ColorUtil.color_7C565B),
                        ),
                      ),
                      Image.asset(assetPath("baby_tips_mika.png")),
                      Positioned(
                          bottom: 0,
                          left: 132.w,
                          child: Image.asset(
                              width: 26.w,
                              height: 21.w,
                              fit: BoxFit.fill,
                              assetPath("baby_tips_arrow.webp")))
                    ],
                  ),
                ),
              ),
              AnimatedPositioned(
                  bottom: state.showList.value ? 350.w : 170.w,
                  duration: const Duration(milliseconds: 300),
                  left: 0,
                  right: 0,
                  child: SizedBox(
                    height: 197.w,
                    width: 375.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Stack(
                          children: [
                            Container(
                              child: GestureDetector(
                                onTap: () {
                                  logic.showList();
                                },
                                child: Stack(
                                  alignment: Alignment.topCenter,
                                  children: [
                                    Container(
                                      margin: EdgeInsets.only(top: 60.w),
                                      child: Image.asset(
                                          width: 284.w,
                                          height: 100.w,
                                          fit: BoxFit.fill,
                                          assetPath(
                                          "baby_page_grass_icon.webp")),
                                    ),
                                    state.lottie.value.startsWith("assets")
                                        ? LottieBuilder.asset(
                                            state.lottie.value,
                                            delegates: LottieDelegates(image:
                                                (LottieComposition composition,
                                                    LottieImageAsset assets) {
                                              if (assets.id == "image_0" ||
                                                  assets.id == "image_1") {
                                                return image;
                                              }
                                              return null;
                                            }),
                                            width: 150,
                                            height: 150,
                                          )
                                        : LottieBuilder.file(
                                            File(state.lottie.value),
                                            width: 150,
                                            height: 150,
                                          ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  )),
              AnimatedPositioned(
                bottom: state.showList.value ? 0 : -444.w,
                duration: const Duration(milliseconds: 300),
                child: SizedBox(
                  height: 444.w,
                  width: 375.w,
                  child: Stack(
                    children: [
                      Positioned(
                          left: 0,
                          right: 0,
                          top: 26.w,
                          bottom: 0,
                          child: Image.asset(
                            assetPath("baby_page_list_bg.png"),
                            fit: BoxFit.fill,
                          )),
                      Positioned(
                        right: 27.w,
                        child: GestureDetector(
                          onTap: () {
                            state.showList.value = false;
                          },
                          child: Image.asset(assetPath("baby_lick_close.png")),
                        ),
                      ),
                      Positioned(
                          left: 47.w,
                          right: 37.w,
                          top: 85.w,
                          bottom: 10.w,
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                "今日孵化任务",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontFamily: FontFamily.jcytFont,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                    color: ColorUtil.color_845D5B),
                              ),
                              SizedBox(
                                height: 4.w,
                                width: 1,
                              ),
                              const Text(
                                "做任务可以缩短孵化时长",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 11, color: Color(0xFFB38447)),
                              ),
                              Expanded(
                                  child: Obx(() => ListView.separated(
                                        scrollDirection: Axis.vertical,
                                        padding: EdgeInsets.only(top: 7.w),
                                        itemCount: state.todayList.length,
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          return _buildItem(context,
                                              state.todayList.elementAt(index));
                                        },
                                        separatorBuilder:
                                            (BuildContext context, int index) {
                                          return SizedBox(
                                            height: 7.w,
                                          );
                                        },
                                      ))),
                            ],
                          ))
                    ],
                  ),
                ),
              )
            ],
          )),
    );
  }

  _buildItem(BuildContext context, BabyDayTask elementAt) {
    final isPay = elementAt.type == "pay";
    print("孵化任务列表");
    return Container(
      padding: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
          color: const Color(0xFFD3BB92),
          borderRadius: BorderRadius.circular(13)),
      child: GestureDetector(
        onTap: () {
          if (elementAt.finished) {
            return;
          }
          if ((elementAt.completedNum) >= (elementAt.times ?? 1)) {
            return;
          }
          logic.todoTask(context, elementAt);
        },
        child: Container(
          decoration: BoxDecoration(
              color: const Color(0xFFF6E6CA),
              borderRadius: BorderRadius.circular(13)),
          height: 66.w,
          child: Stack(
            children: [
              Positioned(
                  left: 6.w,
                  top: 6.w,
                  bottom: 6.w,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      decoration: BoxDecoration(
                          color: const Color(0x80ffffff),
                          borderRadius: BorderRadius.circular(12)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(assetPath("baby_page_clock.png")),
                          Text(
                            isPay ? "-∞" : "-${elementAt.hour}小时",
                            style: const TextStyle(
                                fontSize: 11, color: ColorUtil.color_7C565B),
                          )
                        ],
                      ),
                    ),
                  )),
              Positioned(
                left: 72.w,
                right: 65.w,
                top: 0,
                bottom: 0,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    ((elementAt.times ?? 0) > 1)
                        ? "${elementAt.title ?? ""}(${elementAt.completedNum}/${elementAt.times})"
                        : elementAt.title ?? "",
                    textAlign: TextAlign.start,
                    style: const TextStyle(
                        fontFamily: FontFamily.jcytFont,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: ColorUtil.color_7C565B),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  margin: const EdgeInsets.only(right: 10),
                  child: _getImage(context, elementAt),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  _getImage(BuildContext context, BabyDayTask element) {
    if (element.finished) {
      return Image.asset(assetPath("baby_list_button_finished.png"));
    }
    return ((element.completedNum) >= (element.times ?? 1))
        ? GestureDetector(
            onTap: () {
              logic.takeTask(element);
            },
            child: Image.asset(assetPath("baby_list_button_can_take.png")),
          )
        : Image.asset(assetPath("baby_list_todo.png"));
  }
}
