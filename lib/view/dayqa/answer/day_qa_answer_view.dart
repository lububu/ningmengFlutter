import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/debouncer_extension.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../../../core/widget/appbar/my_appbar.dart';
import '../../../route/Routes.dart';
import '../../../utils/text_input_limit.dart';
import '../../../utils/utils.dart';
import 'day_qa_answer_logic.dart';
import 'day_qa_answer_state.dart';

/// 问答
class DayQaAnswerPage extends StatelessWidget {
  DayQaAnswerPage({Key? key}) : super(key: key);

  final DayQaAnswerLogic logic = Get.put(DayQaAnswerLogic());
  final DayQaAnswerState state = Get.find<DayQaAnswerLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WillPopScope(
          onWillPop: () async {
            if (state.isFromDayQaMainNotPage.value != "") {
              Get.offNamed(Routes.dayQaMainHave, arguments: {"source": state.source.value});
              return false;
            } else {
              return true;
            }
          },
          child: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/day_qa_bg.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              children: [
                MyAppBar(
                  context,
                  false,
                  title: 'Mika问答',
                  rightType: 2,
                  paddingTop: MediaQuery.of(context).padding.top,
                  onLeftClick: () {
                    if (state.isFromDayQaMainNotPage.value != "") {
                      Get.offNamed(Routes.dayQaMainHave, arguments: {"source": state.source.value});
                    } else {
                      Get.back();
                    }
                  },
                ),
                Expanded(
                    child: Stack(
                  children: [
                    Column(
                      children: [
                        _buildTopProblem(),
                        _buildQA(context),
                      ],
                    ),
                    Positioned(
                      left: 44,
                      top: 166,
                      child: Image.asset(
                        'assets/images/day_wd_img3.png',
                        fit: BoxFit.fill,
                      ),
                    )
                  ],
                )),
                _buildInputAndBnt()
              ],
            ),
          )),
    );
  }

  /// 顶部问题
  Widget _buildTopProblem() {
    return Stack(
      children: [
        Container(
          width: 336.w,
          height: 156.h,
          margin: const EdgeInsets.only(top: 22, bottom: 4),
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/day_wd_img1.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: Container(
            width: 180.w,
            margin: const EdgeInsets.only(top: 12),
            child: Obx(() => Text(
                  state.answerBean.value?.question?.title ?? '',
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_7C565B),
                )),
          ),
        ),
        Container(
          width: 48.w,
          height: 36.h,
          margin: const EdgeInsets.only(top: 50, left: 18),
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/day_wd_img2.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: Obx(() => Text(
                state.dayStr.value,
                style: TextStyle(
                    fontSize: 12.sp,
                    color: ColorUtil.color_7C565B,
                    fontWeight: FontWeight.w700),
              )),
        ),
      ],
    );
  }

  /// 问答框
  Widget _buildQA(BuildContext context) {
    return Container(
      width: 336.w,
      height: 426.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            children: [
              Image.asset(
                'assets/images/day_wd_img4.png',
                width: 336.w,
                height: 30.h,
                fit: BoxFit.fill,
              ),
              Image.asset(
                'assets/images/day_wd_img5.png',
                width: 336.w,
                height: 366.h,
                fit: BoxFit.fill,
              ),
              Image.asset(
                'assets/images/day_wd_img6.png',
                width: 336.w,
                height: 30.h,
                fit: BoxFit.fill,
              )
            ],
          ),
          Container(
            margin:
                const EdgeInsets.only(top: 30, bottom: 30, left: 20, right: 20),
            child: MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: Obx(() => Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  returnListHead(),
                  Expanded(
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        alignment: Alignment.topCenter,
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
                            iconTheme: IconThemeData(
                                color: ColorUtil.color_54342F.withAlpha(125)),
                            succeededIcon: const Icon(null),
                          ),
                          footer: ClassicFooter(
                            maxOverOffset: 0,
                            processedText: "",
                            showMessage: false,
                            noMoreIcon: const Icon(null),
                            succeededIcon: const Icon(null),
                            readyText: '',
                            processingText: '',
                            textStyle: TextStyle(
                              color: ColorUtil.color_54342F.withAlpha(125),
                            ),
                            iconTheme: IconThemeData(
                                color: ColorUtil.color_54342F.withAlpha(125)),
                          ),
                          onRefresh: () async {
                            logic.onRefresh();
                          },
                          onLoad: () async {
                            logic.onLoad();
                          },
                          child: ListView.builder(
                            shrinkWrap: true,
                            reverse: true,
                            controller: state.scrollController,
                            itemBuilder: (context, index) {
                              return  state.isOtherAnswer.value && !state.isMyAnswer.value
                                  ? Container()
                                  : _buildAnswerItem(state.answers.value[index].userCode == logic.userCenter.user?.code, index);
                            },
                            itemCount: state.isOtherAnswer.value &&
                                !state.isMyAnswer.value
                                ? 0
                                : state.answers.value?.length,
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              )),
            ),
          )
        ],
      ),
    );
  }

  /// 底部输入框和按钮
  Widget _buildInputAndBnt() {
    return SingleChildScrollView(
      child: Container(
        height: 106.h,
        padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30), topRight: Radius.circular(30)),
            boxShadow: [
              BoxShadow(
                  color: Colors.black12,
                  offset: Offset(15.0, 0.0), //阴影xy轴偏移量
                  blurRadius: 15.0, //阴影模糊程度
                  spreadRadius: 1.0 //阴影扩散程度
                  )
            ]),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 245.w,
              height: 40.h,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/day_wd_img7.png'),
                  fit: BoxFit.fill,
                ),
              ),
              alignment: Alignment.center,
              padding: const EdgeInsets.only(left: 18, right: 18),
              child: Obx(() => TextField(
                    controller: state.inputController,
                    focusNode: state.inputFocusNode,
                    keyboardType: TextInputType.multiline,
                    minLines: 1,
                    textInputAction: TextInputAction.done,
                    cursorColor: ColorUtil.color_F8CC84,
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorUtil.color_54342F,
                        fontWeight: FontWeight.w600),
                    scrollPadding: EdgeInsets.zero,
                    decoration: InputDecoration(
                      hintText: state.isMyAnswer.value ? "要不要补充些什么" : "说说你的想法吧",
                      hintStyle: TextStyle(
                          fontSize: 14.sp,
                          color: ColorUtil.color_C4ACAD,
                          fontWeight: FontWeight.normal),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                    inputFormatters: <TextInputFormatter>[
                      LengthFormatter(300),
                      FilteringTextInputFormatter.singleLineFormatter
                    ],
                    onChanged: (value){
                      state.isInputNull.value = value.isEmpty;
                    },
                  )),
            ),
            GestureDetector(
              onTap: () {
                logic.doHttpAnswerQuestion();
              }.myThrottle(milliseconds: 3000),
              child: Obx(() => Image.asset(
                state.isInputNull.value == false ? 'assets/images/day_wd_img8.png' : "assets/images/day_wd_img8_n.png",
                fit: BoxFit.fill,
              )),
            )
          ],
        ),
      ),
    );
  }

  /// 对方未回答
  Widget _buildNotAnswerItem() {
    return Container(
      height: 60.h,
      margin: const EdgeInsets.only(right: 178, bottom: 14),
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/day_wd_img9.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Text(
        'TA还未回答',
        style: TextStyle(fontSize: 14.sp, color: ColorUtil.color_7A7068),
      ),
    );
  }

  /// 回答
  /// isSelf：是否是自己回答
  Widget _buildAnswerItem(bool isSelf, int index) {
    //最大宽度
    final maxWidth = 214.w;
    //文本内容
    final contentStr = state.answers[index].content ?? "";
    var textStyle = TextStyle(
      fontWeight: FontWeight.w600,
      color: ColorUtil.color_7A7068,
      fontSize: 13.sp,
    );
    //是否多行
    final bool isLine = isTextMultiline(contentStr, textStyle, maxWidth);

    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(20),
      margin: EdgeInsets.only(
          left: isSelf ? 70 : 0, right: isSelf ? 0 : 70, bottom: 14),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(isSelf
              ? (isLine
              ? 'assets/images/day_wd_item1.png'
              : 'assets/images/day_wd_item11.png')
              : isLine
              ? 'assets/images/day_wd_item2.png'
              : 'assets/images/day_wd_item21.png'),
          fit: BoxFit.fill,
          centerSlice: isLine ? const Rect.fromLTRB(20, 20, 100, 35) : null,
        ),
      ),
      constraints: BoxConstraints(
        minHeight: isLine ? 161.h : 108.h,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth,
        ),
        child: Column(
          children: [
            Text(
              contentStr,
              style: textStyle,
            ),
            SizedBox(
              height: 14.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      Jiffy.parse(state.answers.value[index].createTime!,
                          pattern: "yyyy-MM-dd HH:mm:ss")
                          .format(pattern: "yyyy年MM月dd日 HH:mm"),
                      style: TextStyle(
                        color: ColorUtil.color_7A7068,
                        fontSize: 11.sp,
                      ),
                    )
                  ],
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: Image.network(
                    isSelf
                        ? logic.userCenter.user?.head ?? ""
                        : logic.userCenter.user?.other_user?.head ?? "",
                    width: 30.w,
                    height: 30.w,
                    errorBuilder: (ctx, error, ss) {
                      return Image.asset(
                        isSelf
                            ? logic.userCenter.user?.defaultHead() ?? assetPath("default_head_1.webp")
                            : logic.userCenter.user?.otherDefaultHead() ?? assetPath("default_head_2.webp"),
                        width: 30.w,
                        height: 30.w,
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  /// 解锁对方回答
  Widget _buildUnlockItem() {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(right: 70, bottom: 14),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/day_wd_item21.png'),
          fit: BoxFit.fill,
          centerSlice: Rect.fromLTRB(20, 20, 100, 35),
        ),
      ),
      constraints: BoxConstraints(
        minHeight: 161.h,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 214.w,
        ),
        child: Column(
          children: [
            Image.asset(
              'assets/images/day_wd_item3.png',
              width: double.infinity,
              height: 94.h,
              fit: BoxFit.fill,
            ),
            SizedBox(
              height: 14.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 7.w,
                    ),
                    Text(
                      Jiffy.parse(
                              state.answers.value
                                  .where((item) =>
                                      item.userCode! ==
                                      logic.userCenter.user?.other_user?.code!)
                                  .toList()[0]
                                  .createTime!,
                              pattern: "yyyy-MM-dd HH:mm:ss")
                          .format(pattern: "yyyy年MM月dd日 HH:mm"),
                      style: TextStyle(
                        color: ColorUtil.color_7A7068,
                        fontSize: 11.sp,
                      ),
                    )
                  ],
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: Image.network(
                    logic.userCenter.user?.other_user?.head ?? "",
                    width: 30.w,
                    height: 30.w,
                    errorBuilder: (ctx, error, ss) {
                      return Image.asset(
                        logic.userCenter.user?.otherDefaultHead() ?? assetPath("default_head_2.webp"),
                        width: 30.w,
                        height: 30.w,
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  ///判断文本是否多行  这里判断 需要大于两行 才拉伸图片
  bool isTextMultiline(String text, TextStyle style, double maxWidth) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: null, // 不限制行数
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);

    return textPainter.computeLineMetrics().length > 2;
  }

  /// 头部布局
  Widget returnListHead(){
    var returnWidget;
    if(!state.isOtherAnswer.value && !state.isMyAnswer.value){
      returnWidget = _buildNotAnswerItem();
    }else if(!state.isOtherAnswer.value && state.isMyAnswer.value){
      returnWidget = _buildNotAnswerItem();
    }else if(state.isOtherAnswer.value && !state.isMyAnswer.value){
      returnWidget = _buildUnlockItem();
    }else{
      returnWidget = Container();
    }

    return returnWidget;
  }
}
