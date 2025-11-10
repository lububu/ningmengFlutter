import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/utils/Analytics.dart';

import '../../core/widget/appbar/my_appbar.dart';
import '../../dialog/public_dialog.dart';
import '../../main.dart';
import '../../route/Routes.dart';
import 'mail_logic.dart';
import 'mail_state.dart';

/// 信件
class MailPage extends StatelessWidget {
  MailPage({Key? key}) : super(key: key);

  final MailLogic logic = Get.put(MailLogic());
  final MailState state = Get.find<MailLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Container(
              decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/gird_bg.webp'),
              fit: BoxFit.fill,
            ),
          )),
          _buildBgImg(),
          _buildContext(context),
          _buildBottom(),
          _buildAppBar(context),
        ],
      ),
    );
  }

  /// 顶部导航栏
  Widget _buildAppBar(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Obx(() => MyAppBar(
            context,
            state.tabIndex.value == 0 ? true : false,
            title: '',
            rightType: 2,
            paddingTop: MediaQuery.of(context).padding.top,
            bgColor: Colors.transparent,
            rightImg: state.interactionMessageList.isNotEmpty
                ? 'assets/images/mail_clear_y.png'
                : 'assets/images/mail_clear_n.png',
            onRightClick: () {
              if (state.interactionMessageList.isNotEmpty) {
                showPublicDizzyDialog(context, '确定清空内容吗？', '取消', '清空', () {},
                    () {
                  logic.doHttpClearInteractionMessage();
                }, showCloseBtn: false);
              }
            },
          )),
    );
  }

  /// 背景层叠图片
  Widget _buildBgImg() {
    return Positioned(
      right: 0,
      top: 30,
      child: Image.asset(
        'assets/images/mail_img1.png',
        opacity: const AlwaysStoppedAnimation(0.5),
        width: 194.w,
        height: 125.h,
        fit: BoxFit.fill,
      ),
    );
  }

  /// 中间内容
  Widget _buildContext(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 50,
      child: Column(
        children: [
          Row(
            children: [
              Obx(() => GestureDetector(
                    child: Container(
                      width: 90.w,
                      height: 50.w,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(state.tabIndex.value == 0
                              ? 'assets/images/mail_tab_y.png'
                              : 'assets/images/mail_tab_n.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          Positioned(
                            top: 12,
                            child: Text(
                              '互动',
                              style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                  color: state.tabIndex.value == 0
                                      ? ColorUtil.color_7C565B
                                      : ColorUtil.color_607C565B),
                            ),
                          ),
                          Obx(() => Visibility(
                                visible: state
                                    .interactionMessageList.value.isNotEmpty/* || globalStoreData.redPoint.hasNewMail.value*/,
                                child: Container(
                                  margin:
                                      const EdgeInsets.only(left: 50, top: 8),
                                  child: Image.asset(
                                    'assets/images/mail_img_3.png',
                                  ),
                                ),
                              ))
                        ],
                      ),
                    ),
                    onTap: () {
                      state.pageController.jumpToPage(0);
                    },
                  )),
              SizedBox(
                width: 20.w,
              ),
              Obx(() => GestureDetector(
                    child: Container(
                      width: 90.w,
                      height: 50.w,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(state.tabIndex.value == 1
                              ? 'assets/images/mail_tab_y.png'
                              : 'assets/images/mail_tab_n.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          Positioned(
                            top: 12,
                            child: Text(
                              '官方',
                              style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                  color: state.tabIndex.value == 1
                                      ? ColorUtil.color_7C565B
                                      : ColorUtil.color_607C565B),
                            ),
                          ),
                          Visibility(
                            visible: state.isNotRead.value/* || globalStoreData.redPoint.hasNewLetter.value*/,
                            child: Container(
                              margin: const EdgeInsets.only(left: 50, top: 8),
                              child: Image.asset(
                                'assets/images/mail_img_3.png',
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    onTap: () {
                      state.pageController.jumpToPage(1);
                    },
                  )),
              SizedBox(
                width: 20.w,
              ),
              Obx(() => GestureDetector(
                child: Container(
                  width: 90.w,
                  height: 50.w,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(state.tabIndex.value == 2
                          ? 'assets/images/mail_tab_y.png'
                          : 'assets/images/mail_tab_n.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Positioned(
                        top: 12,
                        child: Text(
                          '礼物',
                          style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              color: state.tabIndex.value == 1
                                  ? ColorUtil.color_7C565B
                                  : ColorUtil.color_607C565B),
                        ),
                      ),
                      Obx(() => Visibility(
                        visible: globalStoreData.redPoint.hasNewPackMessage.value,
                        child: Container(
                          margin: const EdgeInsets.only(left: 50, top: 8),
                          child: Image.asset(
                            'assets/images/mail_img_3.png',
                          ),
                        ),
                      ))
                    ],
                  ),
                ),
                onTap: () {
                  state.pageController.jumpToPage(2);
                },
              )),
            ],
          ),
          Container(
              width: 352.w,
              height: 630.h,
              padding: const EdgeInsets.only(left: 16, right: 26, top: 32),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/mail_img_5.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: PageView.builder(
                  onPageChanged: (index) {
                    state.tabIndex.value = index;
                    logic.onCheckTab(index);
                  },
                  controller: state.pageController,
                  itemCount: 3,
                  physics:
                      const PageScrollPhysics(parent: BouncingScrollPhysics()),
                  itemBuilder: (BuildContext context, int index) {
                    return Obx(() => index == 0
                        ? state.interactionMessageList.value.isNotEmpty
                            ? _buildInteractionView()
                            : _dataNull()
                        : index == 1 ? state.officialMessageList.value.isNotEmpty
                            ? _buildOfficialView()
                            : _dataNull()
                            :state.giftMessageList.value.isNotEmpty
                            ? _buildgiftView()
                            : _dataNull()
                    );
                  })
              )
        ],
      ),
    );
  }

  /// 底部浮动布局
  Widget _buildBottom() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        height: 126.h,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/mail_img_4.png'),
            fit: BoxFit.fill,
          ),
        ),
        padding: const EdgeInsets.only(top: 70),
        alignment: Alignment.topCenter,
        child: Obx(() => Text(
              'Tips：${state.bomTip.value}',
              style:
                  TextStyle(fontSize: 12.sp, color: ColorUtil.color_6054342F),
            )),
      ),
    );
  }

  /// 互动ListView
  Widget _buildInteractionView() {
    return MediaQuery.removePadding(
        context: Get.context!,
        removeTop: true,
        child: EasyRefresh(
            controller: state.easyRefreshController,
            header: ClassicHeader(
              processingText: '刷新ing~',
              readyText: '刷新ing~',
              processedText: '刷新完成~',
              showMessage: false,
              armedText: '刷新ing~',
              dragText: '刷新ing~',
              textStyle: TextStyle(
                color: ColorUtil.color_54342F.withAlpha(125),
              ),
              iconTheme:
                  IconThemeData(color: ColorUtil.color_54342F.withAlpha(125)),
              succeededIcon: const Icon(null),
            ),
            footer: ClassicFooter(
              processedText: "到底啦~",
              showMessage: false,
              noMoreIcon: const Icon(null),
              readyText: '加载ing~',
              processingText: '加载ing~',
              textStyle: TextStyle(
                color: ColorUtil.color_54342F.withAlpha(125),
              ),
              iconTheme:
                  IconThemeData(color: ColorUtil.color_54342F.withAlpha(125)),
            ),
            onRefresh: () async {
              logic.onRefresh();
            },
            onLoad: () async {
              logic.onLoad();
            },
            child: Obx(
              () => AnimatedList(
                key: state.animatedListKey,
                initialItemCount: state.interactionMessageList.length,
                itemBuilder: (context, index, animation) {
                  return _buildInteractionItem(index);
                },
              ),
            )));
  }

  /// 官方ListView
  Widget _buildOfficialView() {
    return MediaQuery.removePadding(
      context: Get.context!,
      removeTop: true,
      child: ListView.builder(
        itemBuilder: (context, index) {
          return _buildOfficialItem(index);
        },
        itemCount: state.officialMessageList.value.length,
      ),
    );
  }

  /// 礼物ListView
  Widget _buildgiftView() {
    return MediaQuery.removePadding(
        context: Get.context!,
        removeTop: true,
        child: EasyRefresh(
            controller: state.easyGiftRefreshController,
            header: ClassicHeader(
              processingText: '刷新ing~',
              readyText: '刷新ing~',
              processedText: '刷新完成~',
              showMessage: false,
              armedText: '刷新ing~',
              dragText: '刷新ing~',
              textStyle: TextStyle(
                color: ColorUtil.color_54342F.withAlpha(125),
              ),
              iconTheme:
              IconThemeData(color: ColorUtil.color_54342F.withAlpha(125)),
              succeededIcon: const Icon(null),
            ),
            footer: ClassicFooter(
              processedText: "到底啦~",
              showMessage: false,
              noMoreIcon: const Icon(null),
              readyText: '加载ing~',
              processingText: '加载ing~',
              textStyle: TextStyle(
                color: ColorUtil.color_54342F.withAlpha(125),
              ),
              iconTheme:
              IconThemeData(color: ColorUtil.color_54342F.withAlpha(125)),
            ),
            onRefresh: () async {
              logic.onGiftRefresh();
            },
            onLoad: () async {
              logic.onGiftLoad();
            },
            child: ListView.builder(
              itemBuilder: (context, index) {
                return _buildGiftItem(index);
              },
              itemCount: state.giftMessageList.value.length,
            )));
  }

  /// 互动Item
  Widget _buildInteractionItem(int index) {
    if (index >= state.interactionMessageList.length) {
      return Container();
    }

    return GestureDetector(
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 90.h,
            margin: const EdgeInsets.only(left: 14, top: 14),
            padding: const EdgeInsets.only(left: 18, right: 12),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/mail_img_6.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  state.interactionMessageList.value[index].title ?? '',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_7C565B),
                ),
                SizedBox(
                  height: 14.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      state.interactionMessageList.value[index].createTime
                              ?.substring(0, 16) ??
                          '',
                      style: TextStyle(
                          fontSize: 11.sp, color: ColorUtil.color_E8A52F),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Image.asset(
                        'assets/images/mail_img_7.png',
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
          Positioned(
            left: 6,
            child: Image.asset(
              'assets/images/mail_img_8.png',
            ),
          )
        ],
      ),
      onTap: () {
        String typeName = "";
        switch (state.interactionMessageList.value[index].type) {
          case "diary": // 日记
            typeName = "闺蜜日记";
            break;
          case "comment_diary": // 评论了日记
            typeName = "闺蜜日记评论";
            break;
          case "picture": // 相册
            typeName = "闺蜜相册";
            break;
          case "anniversary" || "pre_anniversary": // 纪念日当天、提前三天提醒纪念日
            typeName = "纪念日";
            break;
          case "question": // 问答
            typeName = "闺蜜mika问答";
            break;
          case "create_tacit_question": // 创建了（出题）你问我猜
            typeName = "你问我猜出题";
            break;
          case "create_tacit_pic_question": // 创建了（出题）你画我猜
            typeName = "你画我猜出题";
            break;
          case "create_tacit_perform": // 创建了（出题）你演我猜
            typeName = "你演我猜出题";
            break;
          case "answer_tacit_question": // 回答了你问我猜
            typeName = "你问我猜答题";
          case "answer_tacit_perform": // 回答了你演我猜
            typeName = "你演我猜答题";
            break;
          case "answer_tacit_pic_question": // 回答了你画我猜
            typeName = "你画我猜答题";
            break;
        }
        ssReportSSEEvent("letter_remind_ck", parameters: {"type": typeName});
        logic.doHttpReadInteraction(index);
      },
    );
  }

  /// 官方Item
  Widget _buildOfficialItem(int index) {
    return GestureDetector(
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 90.h,
            margin: EdgeInsets.only(left: 16, top: 14, bottom: index == state.officialMessageList.length - 1 ? 70 : 0),
            padding: const EdgeInsets.only(left: 50),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                    !state.officialMessageList.value[index].isNotRead!
                        ? 'assets/images/mail_img_9_n.png'
                        : 'assets/images/mail_img_9.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        state.officialMessageList.value[index].name ?? '',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w700,
                            color: ColorUtil.color_7C565B),
                      ),
                      SizedBox(
                        height: 14.h,
                      ),
                      Text(
                        state.officialMessageList.value[index].createTime
                                ?.substring(0, 10) ??
                            '',
                        style: TextStyle(
                            fontSize: 11.sp, color: ColorUtil.color_E8A52F),
                      )
                    ],
                  ),
                ),
                Visibility(
                  visible:
                      state.officialMessageList.value[index].awards.isNotEmpty,
                  child: Stack(
                    children: [
                      Container(
                        width: 116.w,
                        height: 74.h,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/mail_img1.png'),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      state.officialMessageList.value[index].awards[0].type ==
                              "furniture"
                          ? Container(
                              width: 74.w,
                              height: 74.h,
                              child: CachedNetworkImage(
                                imageUrl: state.officialMessageList.value[index]
                                        .awards[0].furniture?.popImg ??
                                    "",
                                fit: BoxFit.contain,
                              ),
                            )
                          : Image.asset(
                              'assets/images/task_linshi_img.png',
                              width: 74.w,
                              height: 74.h,
                              fit: BoxFit.cover,
                            ),
                      Positioned(
                        bottom: 6,
                        right: 30,
                        child: Text(
                          '*${state.officialMessageList.value[index].awards[0].count}',
                          style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w700,
                              color: ColorUtil.color_7C565B),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          Visibility(
            visible: state.officialMessageList.value[index].isNotRead!,
            child: Positioned(
              left: 6,
              child: Image.asset(
                'assets/images/mail_img_8.png',
              ),
            ),
          )
        ],
      ),
      onTap: () {
        ssReportSSEEvent("letter_official_ck", parameters: {
          "short": state.officialMessageList.value[index].name ?? ''
        });
        logic.doHttpReadLetter(index);
      },
    );
  }

  /// 礼物Item
  Widget _buildGiftItem(int index) {
    final formatter = DateFormat('yyyy-MM-dd');
    return GestureDetector(
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 90.h,
            margin: EdgeInsets.only(left: 16, top: 14, bottom: index == state.giftMessageList.value.length - 1 ? 70 : 0),
            padding: const EdgeInsets.only(left: 40),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/mail_gift_bg.webp'),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  state.giftMessageList.value[index].title ?? '',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_7C565B),
                ),
                SizedBox(
                  height: 14.h,
                ),
                Text(
                  formatter.format(DateTime.fromMillisecondsSinceEpoch(state.giftMessageList.value[index].createTime ?? 0)).substring(0,10),
                  style: TextStyle(
                      fontSize: 11.sp, color: ColorUtil.color_F0B3B3),
                )
              ],
            ),
          ),
          Visibility(
            visible: state.giftMessageList.value[index].hasTaken! == false ? true : false,
            child: Positioned(
              left: 6,
              child: Image.asset(
                'assets/images/mail_img_8.png',
              ),
            ),
          )
        ],
      ),
      onTap: () {
        logic.doHttpReadGift(index);
      },
    );
  }

  /// 空数据布局
  Widget _dataNull() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          'assets/images/mail_not_data.png',
        ),
        Text(
          '什么也没有哦~',
          style: TextStyle(
              fontSize: 14.sp,
              color: ColorUtil.color_846065,
              fontWeight: FontWeight.w600),
        )
      ],
    );
  }
}
