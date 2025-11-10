import 'dart:async';
import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/phone/data/mi_circle_list_data.dart';
import 'package:mika/view/phone/widget/phone_mi_emotion.dart';
import 'package:mika/view/phone/widget/phone_mi_history.dart';
import 'package:mika/view/phone/widget/phone_mi_photo_detail.dart';
import 'package:mika/view/utils/animation_widget.dart';
import 'package:mika/view/utils/global_utils.dart';

import '../../../net/api.dart';
import '../../../utils/Analytics.dart';
import '../logic.dart';
import '../state.dart';

///手机mi圈页面
class MiCircleWidget extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return MiCircleState();
  }
}

class MiCircleState extends State<MiCircleWidget>
    with SingleTickerProviderStateMixin {
  final PhoneLogic logic = Get.put(PhoneLogic());
  final PhoneState state = Get.find<PhoneLogic>().state;
  UserManager userManager = Get.find<UserManager>();
  late AnimationController _rotationController;
  ScrollController scrollController = ScrollController();
  String mikaName = "mika";
  String head = "";
  String defaultHead = "";

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(); // 自动循环播放
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (state.chatMessages.isNotEmpty != true &&
          state.topCircleData.value != null) {
        ssReportSSEEvent("mi_im",
            parameters: {"name": state.topCircleData.value!.name});
        state.chatMessages.add(Items("mika", "",
            img: state.topCircleData.value!.img,
            children: state.topCircleData.value!.items));
      }
      startNextChat(state.chatMessages.firstOrNull?.children);
      _scrollToBottom();
    });
    mikaName = userManager.user?.mika?.name ?? "mika";
    head = userManager.user?.head ?? "";
    defaultHead =
        assetPath(userManager.user?.defaultHead() ?? "default_head_1.webp");
    requestMiCircleHistory();
  }

  Timer? _timer;
  final random = Random();

  startNextChat(List<Items>? children) async {
    _timer?.cancel();
    print("startNextChat:${children?.length}");
    if (children == null || children.isEmpty) {
      state.inTyping.value = false;
      if (((state.chatMessages.firstOrNull?.motionTitle?.isNotEmpty) != true)) {
        logic.finishMiCircle(state.topCircleData.value);
        logic.saveMiCircle();
      }
      return;
    }
    if (children.length == 1 && children.first.role != "user") {
      state.inTyping.value = true;
      _timer =
          Timer(Duration(milliseconds: random.nextInt(2000) + 1000), () async {
        state.chatMessages.insert(0, children.first);
        _scrollToBottom();
        logic.saveMiCircle();
        startNextChat(state.chatMessages.firstOrNull?.children);
      });
    } else {
      state.inTyping.value = false;
    }
  }

  onInputSelect() {
    final items = state.chatMessages.firstOrNull?.children;
    print("展示用户选项:${items?.length}");
    if (items?.isNotEmpty != true) {
      return;
    }
    state.currentUserItem.clear();
    state.currentUserItem.addAll(items!);
  }

  onUserSelect(Items item) {
    if (state.inTyping.value) {
      return;
    }
    state.chatMessages.insert(0, item);
    _scrollToBottom();
    state.currentUserItem.clear();
    startNextChat(item.children);
  }

  ///请求历史
  requestMiCircleHistory() {
    Api.post((client) {
      return client.listMoments();
    }).then((result) {
      if (result != null) {
        state.messageHistory.clear();
        state.messageHistory.addAll(result.items);
        state.hasUnReadMiCircle.value = result.items
                .firstWhereOrNull((element) => (element.hasFinished != true)) !=
            null;
      }
    }).catchError((e) {
      print("获取米家圈信息失败:${e.toString()}");
    });
  }

  _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _rotationController.dispose();
    scrollController.dispose();
    ssReportSSEEvent("mi_return", parameters: {
      "name": state.topCircleData.value?.name,
      "state": state.topCircleData.value?.hasFinished
    });
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Stack(
          alignment: Alignment.topCenter,
          fit: StackFit.expand,
          children: [
            Positioned(
                left: 19.w,
                right: 20.w,
                top: 68.w,
                height: 450.w,
                child: Image.asset(
                  assetPath("mi_circle_bg.webp"),
                  fit: BoxFit.fill,
                )),
            buildStatusBar(),
            Positioned(
                left: 19.w,
                top: 68.w,
                right: 20.w,
                bottom: 72.w,
                child: buildMessageContent()),
          ],
        ));
  }

  Widget buildMessageContent() {
    return Column(
      children: [
        Expanded(
          child: Container(
            alignment: Alignment.topCenter,
            child: ListView.builder(
                controller: scrollController,
                padding: EdgeInsets.zero,
                reverse: true,
                shrinkWrap: true,
                itemCount: state.chatMessages.length,
                itemBuilder: buildMessageItem),
          ),
        ),
        buildInputGroup()
      ],
    );
  }

  Widget buildInputGroup() {
    return Container(
      width: double.maxFinite,
      padding:
          EdgeInsets.only(left: 10.w, right: 10.w, top: 15.w, bottom: 20.w),

      ///上半部阴影的背景
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16), topRight: Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 3,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Obx(() => (state.currentUserItem.isNotEmpty)
              ? ListView.separated(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  separatorBuilder: (_, __) => SizedBox(height: 6.w),
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: state.currentUserItem.length,
                  itemBuilder: buildSelectButton)
              : const SizedBox()),
          if (state.currentUserItem.isNotEmpty != true)
            GestureDetector(
              onTap: () {
                if ((!state.inTyping.value &&
                    state.chatMessages.firstOrNull?.children?.isNotEmpty ==
                        true)) {
                  onInputSelect();
                }
                if (state.chatMessages.firstOrNull?.children?.isNotEmpty !=
                    true) {
                  MyToastUtil.showFormalToast("下次再聊吧~");
                }
              },
              child: Container(
                width: 229.w,
                height: 35.w,
                padding: EdgeInsets.only(left: 23.w),
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(assetPath((!state.inTyping.value &&
                                state.chatMessages.firstOrNull?.children
                                        ?.isNotEmpty ==
                                    true)
                            ? "mi_circle_input_able.webp"
                            : "mi_circle_input_disable.webp")))),
                child: Text(
                  "聊点什么呢…",
                  style: TextStyle(
                      fontFamily: FontFamily.jcytFont,
                      fontSize: 12.sp,
                      color: const Color(0xff7C565B)),
                ),
              ),
            )
        ],
      ),
    );
  }

  Widget buildSelectButton(BuildContext context, int index) {
    final item = state.currentUserItem[index];
    print("创建按钮");
    return GestureDetector(
      onTap: () {
        onUserSelect(item);
      },
      child: Container(
        height: 40.w,
        width: 220.w,
        decoration: BoxDecoration(
            image: DecorationImage(
                image:
                    AssetImage(assetPath("mi_circle_input_button_bg.webp")))),
        alignment: Alignment.center,
        child: Text(
          item.content ?? "",
          style: TextStyle(
              fontFamily: FontFamily.jcytFont,
              fontSize: 12.sp,
              color: const Color(0xff7C565B)),
        ),
      ),
    );
  }

  Widget buildMessageItem(BuildContext context, int index) {
    final item = state.chatMessages[index];
    if (item.img?.isNotEmpty == true) {
      return Container(
        width: double.maxFinite,
        padding:
            EdgeInsets.only(top: 10.w, bottom: 10.w, left: 7.w, right: 45.w),
        child: Row(
          spacing: 10.w,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
                width: 34.w,
                height: 34.w,
                fit: BoxFit.fill,
                assetPath("mi_circle_mika_head.webp")),
            GestureDetector(
              onTap: () {
                logic.putPage(MiImgWidget(item.img!));
              },
              child: CachedNetworkImage(
                imageUrl: item.img!,
                scale: 4,
              ),
            )
          ],
        ),
      );
    }
    Widget msg;
    if (item.role == "mika") {
      msg = Container(
        width: double.maxFinite,
        padding:
            EdgeInsets.only(top: 10.w, bottom: 10.w, left: 7.w, right: 45.w),
        child: Row(
          spacing: 4.w,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
                width: 34.w,
                height: 34.w,
                fit: BoxFit.fill,
                assetPath("mi_circle_mika_head.webp")),
            Container(
              constraints: BoxConstraints(
                maxWidth: 154.w,
              ),
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.fill,
                      image: AssetImage(
                          assetPath("mi_circle_chat_bg_white.webp")))),
              child: Text(
                item.content ?? "",
                style: TextStyle(
                    fontFamily: FontFamily.jcytFont,
                    fontSize: 13.sp,
                    color: const Color(0xff6C6058)),
              ),
            )
          ],
        ),
      );
    } else {
      msg = Container(
        padding:
            EdgeInsets.only(left: 45.w, right: 7.w),
        alignment: Alignment.topRight,
        width: double.maxFinite,
        child: Stack(
          alignment: Alignment.centerRight,
          children: [
            Container(margin: EdgeInsets.only(right: 39.w),
              padding: EdgeInsets.all(14.w),
              constraints: BoxConstraints(
                maxWidth: 154.w,
              ),
              decoration: BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.fill,
                      image: AssetImage(
                          assetPath("mi_circle_chat_bg_green.webp")))),
              child: Text(
                item.content ?? "",
                style: TextStyle(
                    fontFamily: FontFamily.jcytFont,
                    fontSize: 13.sp,
                    color: const Color(0xff6C6058)),
              ),
            ),
            Stack(
              children: [
                Container(
                  width: 34.w,
                  height: 34.w,
                  margin:   EdgeInsets.only(left:14.w, top: 14.w, bottom: 14.w),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.w),
                      border: Border.all(
                          color: const Color(0xff7C565B), width: 1.w)),
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: head,
                      width: 30.w,
                      height: 30.w,
                      fit: BoxFit.fill,
                      errorWidget: (context, url, error) {
                        return Image.asset(
                          defaultHead,
                          width: 34.w,
                          height: 34.w,
                          fit: BoxFit.fill,
                        );
                      },
                    ),
                  ),
                ),
                if (globalStoreData.mProperty.value?.isVip() == true)
                  Positioned(
                      top: 0.w,
                      left: 7.w,
                      child: Transform.rotate(angle: -0.2, child: Image.asset(
                          width: 25.w,
                          height: 25.w,
                          fit: BoxFit.fill,
                          assetPath("vip_indicator.webp")),)),
              ],
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        msg,
        if (item.motionTitle?.isNotEmpty == true)
          (item.isOpenEmotion ?? false)
              ? Container(
                  child: GestureDetector(
                    onTap: () {
                      if (fastClick()) {
                        return;
                      }
                      logic.putPage(MiEmotionWidget(
                          item.motionTitle ?? "", item.motionContent ?? ""));
                      item.isOpenEmotion = true;
                      logic.finishMiCircle(state.topCircleData.value);
                    },
                    child: Image.asset(
                        width: 118.w,
                        height: 90.w,
                        fit: BoxFit.fill,
                        assetPath("mi_emotion_icon_opened.webp")),
                  ),
                )
              : AnimationWidget(
                  end: 0.1,
                  duration: const Duration(milliseconds: 1000),
                  revers: true,
                  repeatCount: (item.isOpenEmotion == true) ? 1 : 10000,
                  (BuildContext context, Animation<double> animation) {
                  return AnimatedBuilder(
                      animation: animation,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: pi * 2 * animation.value,
                          child: GestureDetector(
                            onTap: () {
                              item.isOpenEmotion = true;
                              state.chatMessages.refresh();
                              logic.finishMiCircle(state.topCircleData.value);
                              logic.putPage(MiEmotionWidget(
                                  item.motionTitle ?? "",
                                  item.motionContent ?? ""));
                            },
                            child: Container(
                                child: Image.asset(
                                    width: 131.w,
                                    height: 89.w,
                                    fit: BoxFit.fill,
                                    assetPath("mi_emotion_icon.webp"))),
                          ),
                        );
                      });
                }),
        if (item.children?.isNotEmpty != true)
          Container(
            padding: EdgeInsets.only(top: 13.w, bottom: 10.w),
            child: Image.asset(
                fit: BoxFit.fill, assetPath("mi_circle_div_line.webp")),
          )
      ],
    );
  }

  Widget buildStatusBar() {
    return Positioned(
      left: 19.w,
      top: 10.w,
      right: 20.w,
      height: 58.w,
      child: Container(
        padding: EdgeInsets.only(
          top: 16.w,
        ),
        color: Colors.white,
        child: Stack(
          children: [
            Positioned(
                left: 6.w,
                top: 5.w,
                child: GestureDetector(
                  onTap: () {
                    logic.backPress();
                  },
                  child: Container(
                    padding: EdgeInsets.all(5.w),
                    child: Image.asset(
                      width: 24.w,
                      height: 24.w,
                      fit: BoxFit.fill,
                      assetPath("phone_back_icon.png"),
                    ),
                  ),
                )),
            Center(
              child: Obx(() => Text(
                    state.inTyping.value ? "对方正在输入…" : mikaName,
                    style: TextStyle(
                        color: const Color(0xff7C565B),
                        fontSize: 13.w,
                        fontFamily: FontFamily.jcytFont,
                        fontWeight: FontWeight.w700),
                  )),
            ),
            Positioned(
                right: 4.w,
                top: 7.w,
                child: GestureDetector(
                  onTap: () {
                    logic.putPage(MiHistoryWidget());
                  },
                  child: Container(
                    padding: EdgeInsets.all(5.w),
                    child: Image.asset(
                        width: 20.w,
                        height: 20.w,
                        fit: BoxFit.fill,
                        assetPath("mi_circle_history_enter.webp")),
                  ),
                )),
            if (state.hasUnReadMiCircle.value)
              Positioned(
                  right: 8.w,
                  top: 13.w,
                  child: GestureDetector(
                    onTap: () {},
                    child: Image.asset(
                        width: 8.w,
                        height: 8.w,
                        fit: BoxFit.fill,
                        assetPath("mi_circle_history_red_point.webp")),
                  ))
          ],
        ),
      ),
    );
  }
}
