import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';
import 'package:mika/view/mine/mine_feedback_logic.dart';
import 'package:mika/view/mine/mine_feedback_state.dart';

import '../../user/user_center.dart';
import '../../utils/utils.dart';

///个人中心 意见反馈
class MineFeedBackPage extends StatelessWidget {
  MineFeedBackPage({Key? key}) : super(key: key);

  final MineFeedBackLogic logic = Get.put(MineFeedBackLogic());
  final MineFeedBackState state = Get.find<MineFeedBackLogic>().state;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus(); // 让所有 `TextField` 失去焦点
      },
      child: Scaffold(
        body: SafeArea(
          top: false,
          bottom: false,
          child: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/gird_bg.webp'),
                fit: BoxFit.fill,
              ),
            ),
            width: double.infinity,
            height: double.infinity,
            child: Stack(
              children: [
                Column(
                  children: [
                    // 顶部导航栏
                    MyAppBar(
                      context,
                      false,
                      title: '意见反馈',
                      rightType: 2,
                      paddingTop: MediaQuery.of(context).padding.top,
                      bgColor: Colors.transparent,
                    ),

                    //下方的内容
                    Expanded(
                      child: Obx(
                        () => EasyRefresh(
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

                          onRefresh: () async {
                            logic.onRefresh();
                          },
                          // onLoad: () async {
                          //   logic.onLoad();
                          // },
                          child: ListView(
                            controller: state.scrollController,
                            padding: const EdgeInsets.all(0),
                            children: [
                              MineFeedBackListItemWidget(
                                iconImgPath: '',
                                contentStr:
                                    '宝宝你好！请在这里给我们发送你需要反馈的问题或建议，我们一定会尽快优化🥺给你带来更好的体验的～',
                                isMy: false,
                              ),
                              MineFeedBackListItemWidget(
                                iconImgPath: '',
                                contentStr: '请问你有哪些建议呢？',
                                isMy: false,
                              ),
                              ...state.feedbackList.value.map((element) {
                                return MineFeedBackListItemWidget(
                                  iconImgPath: logic.userCenter.user?.head ?? '',
                                  contentStr: element.text ?? '',
                                  isMy: element.type == 1,
                                );
                              }).toList(),
                              SizedBox(height: 130.h + state.bottomNaviHeight.value),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                //底部输入框
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: bottomInput(),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  //底部输入框
  Widget bottomInput() {
    return Container(
      // height: 60.h + state.bottomNaviHeight.value,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.h),
          topRight: Radius.circular(20.h),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0xffEDEDED),
            offset: Offset(0, -0.8),
            blurRadius: 2, // 阴影模糊度
          )
        ],
      ),
      child: Container(
        margin:
            EdgeInsets.only(bottom: 36.h, top: 16.h),
        child: Row(
          children: [
            Container(
              margin: EdgeInsets.only(left: 16.w),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/exchange_input.png'),
                  fit: BoxFit.fill,
                ),
              ),
              constraints: BoxConstraints(
                maxWidth: 246.w, // 限制最大宽度
              ),
              child: IntrinsicHeight(
                child: TextField(
                  keyboardType: TextInputType.multiline, // 允许多行输入
                  maxLines: 5,
                  minLines: 1,
                  controller: state.textFiledController,
                  decoration: InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
                    border: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    hintText: '请输入您的意见',
                    hintStyle: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xff999999),
                    ),
                  ),
                  onChanged: (value) {
                    // print('$value');
                    state.inputString.value = value;
                  },
                ),
              ),
            ),
            TextButton(
              style: ButtonStyle(
                // 移除点击涟漪效果
                overlayColor: MaterialStateProperty.all(Colors.transparent),
                // 移除点击时的阴影/高亮效果
                splashFactory: NoSplash.splashFactory,
                // 移除点击时的动画反馈
                enableFeedback: false,
              ),
              onPressed: () {
                if (state.inputString.value.isEmpty) {
                  MyToastUtil.showFormalToast('请输入您的意见');
                  return;
                }
                logic.addFeedBack(state.inputString.value);
                state.textFiledController.clear();
                state.inputString.value = '';
              },
              child: Obx(
                () => Container(
                  alignment: Alignment.center,
                  width: 80.w,
                  height: 40.h, //mine_feedback_send_btn_not_img
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(state.inputString.value.isEmpty
                          ? 'assets/images/mine_feedback_send_btn_not_img.png'
                          : 'assets/images/mine_feedback_send_btn_yes_img.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//聊天气泡
class MineFeedBackListItemWidget extends StatelessWidget {
  //头像
  final String iconImgPath;
  //内容
  final String contentStr;
  //是否是自己
  final bool isMy;

  final userCenter = Get.find<UserManager>();

  MineFeedBackListItemWidget(
      {Key? key,
      required this.iconImgPath,
      required this.contentStr,
      required this.isMy})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    //最大宽度
    double maxWidth = 210.w;
    //文本样式
    TextStyle textStyle = TextStyle(
      fontSize: 12.sp,
      color: ColorUtil.color_6C6058,
    );
    //是否多行
    bool isLine = isTextMultiline(contentStr, textStyle, maxWidth);
    //判断是自己
    if (isMy) {
      return Container(
        margin: const EdgeInsets.only(top: 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              constraints: BoxConstraints(
                minHeight: 60.h, // 设置最小高度
              ),
              margin: EdgeInsets.only(right: 12.w),
              padding: EdgeInsets.all(20.w),
              alignment: Alignment.centerRight,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(isLine
                      ? 'assets/images/mine_feedback_right_c_bg.png'
                      : 'assets/images/mine_feedback_right_d_bg.png'),
                  fit: BoxFit.fill,
                  centerSlice:
                      isLine ? const Rect.fromLTRB(120, 40, 121, 41) : null,
                ),
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: maxWidth,
                ),
                child: Text(
                  contentStr,
                  style: textStyle,
                ),
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(18.w),
              child: Image.network(
                iconImgPath,
                width: 40.w,
                height: 40.w,
                fit: BoxFit.fill,
                errorBuilder: (ctx, error, ss) {
                  return Image.asset(
                    userCenter.user?.defaultHead() ?? assetPath("default_head_1.webp"),
                    width: 40.w,
                    height: 40.w,
                    fit: BoxFit.fill,
                  );
                },
              ),
            ),
            SizedBox(
              width: 16.w,
            ),
          ],
        ),
      );
    }

    //返回的是系统回复的消息
    return Container(
      margin: const EdgeInsets.only(top: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(20.w)),
              // color: Colors.cyan,
            ),
            margin: EdgeInsets.only(left: 16, top: 10.h),
            child: Image.asset(
              'assets/images/mine_feedback_pic_kf.png',
              width: 40.w,
              height: 40.h,
              fit: BoxFit.fill,
            ),
          ),
          Container(
            constraints: BoxConstraints(
              minHeight: 60.h, // 设置最小高度
            ),
            margin: EdgeInsets.only(left: 12.w),
            padding: EdgeInsets.all(20.w),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(isLine
                    ? 'assets/images/mine_feedback_left_c_bg.png'
                    : 'assets/images/mine_feedback_left_d_bg.png'),
                fit: BoxFit.fill,
                centerSlice:
                    isLine ? const Rect.fromLTRB(120, 40, 121, 41) : null,
              ),
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: maxWidth,
              ),
              child: Text(
                contentStr,
                style: textStyle,
              ),
            ),
          )
        ],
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
}
