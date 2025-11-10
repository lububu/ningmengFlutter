import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:drawing_animation/drawing_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:screenshot/screenshot.dart';

import '../bean/tacit_picture_detail_bean.dart';
import '../constant/ColorUtil.dart';
import '../core/utils/my_toast_util.dart';
import '../user/user_center.dart';
import '../view/tacit/whatTheDoodle/set/painting/bean/drawing_path_model.dart';

showPaintingShareDialog(
    BuildContext context,
    TacitPictureDetailBean tacitPictureDetailBean,
    Function onShareWx,
    Function onShareWxFriend,
    Function onShareQQ,
    Function onShareQzone,
    Function onSave) {
  showDialog(
      context: Get.context!,
      barrierDismissible: true,
      useSafeArea: false,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: Center(
            child: PopScope(
                canPop: true,
                child: PaintingShareDialog(
                    tacitPictureDetailBean: tacitPictureDetailBean,
                    onShareQQ: onShareQQ,
                    onShareWx: onShareWx,
                    onShareWxFriend: onShareWxFriend,
                    onShareQzone: onShareQzone,
                    onSave: onSave)),
          ),
        );
      });
}

/// 你画我猜分享弹窗
class PaintingShareDialog extends StatefulWidget {
  Function onShareQQ;
  Function onShareWx;
  Function onShareWxFriend;
  Function onShareQzone;
  Function onSave;
  TacitPictureDetailBean tacitPictureDetailBean;

  PaintingShareDialog(
      {required this.onShareQQ,
        required this.onShareWx,
        required this.onShareWxFriend,
        required this.onShareQzone,
        required this.onSave,
      required this.tacitPictureDetailBean,
      Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _PaintingShareDialogState();
  }
}

class _PaintingShareDialogState extends State<PaintingShareDialog>
    with SingleTickerProviderStateMixin {
  final ScreenshotController screenshotController = ScreenshotController();
  var radius = 22.0;
  final userCenter = Get.find<UserManager>();

  /// ViewPager需要的控制器和所需截图控制器列表
  late PageController pageController;
  late List<ScreenshotController> pageScreenshotControllers;

  /// ViewPager当前页码
  var currentPage = 0;

  /// SVG播放动画控制器
  late AnimationController drawingController;

  /// 路径对象
  var allPaths = <List<Path>>[].obs;

  /// 存储画笔对象
  var allPaints = <List<Paint>>[].obs;

  /// 截图类型 0：长图 1：ViewPager
  var screenshotType = 0;

  _PaintingShareDialogState();

  @override
  void initState() {
    super.initState();
    // 初始化ViewPager控制器和所需截图控制器
    pageController = PageController(viewportFraction: 0.9);
    final questionCount = widget.tacitPictureDetailBean.questions!.length;
    pageScreenshotControllers =
        List.generate(questionCount, (index) => ScreenshotController());

    drawingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 0),
    );

    for (var i = 0; i < widget.tacitPictureDetailBean.questions!.length; i++) {
      startDrawing(i);
    }
    ssReportSSEEvent("share_im", parameters: {
      "entrance": "Mika你画我猜阅卷完成",
    });
  }

  @override
  void dispose() {
    super.dispose();
    drawingController.dispose();
    pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            // 固定顶部栏
            Container(
              margin: EdgeInsets.only(left: 24, right: 24, top: 48.h),
              child: widget.tacitPictureDetailBean.questions!.length > 1
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          screenshotType == 0
                              ? '长图预览'
                              : '分页预览（${currentPage + 1}/${widget.tacitPictureDetailBean.questions!.length}）',
                          style:
                              TextStyle(fontSize: 12.sp, color: Colors.white),
                        ),
                        GestureDetector(
                          child: Container(
                            width: 73.w,
                            height: 28.h,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    'assets/images/painting_share_btn.png'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              screenshotType == 0 ? '切换分页' : '切换长图',
                              style: TextStyle(
                                  fontSize: 11.sp,
                                  color: ColorUtil.color_7C565B,
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                          onTap: () {
                            setState(() {
                              if (screenshotType == 0) {
                                screenshotType = 1;
                              } else {
                                screenshotType = 0;
                              }
                            });
                          },
                        )
                      ],
                    )
                  : const SizedBox(),
            ),
            SizedBox(height: 20.h),
            screenshotType == 0
                ? buildLongImageLayout()
                : buildViewPagerLayout(),
          ],
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.only(left: 24, right: 24, bottom: 12),
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/share_bottom_group_bg.webp'),
                fit: BoxFit.fitWidth,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/qa_share_wx.png',
                            width: 46.w,
                            height: 46.h,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            height: 6.h,
                          ),
                          Text(
                            '微信',
                            style: TextStyle(
                                color: ColorUtil.color_54342F,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      onTap: () {
                        screenshotType == 0 ? _save(0) : _saveViewPager(0);
                      },
                    ),
                    GestureDetector(
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/qa_share_wx_friend.png',
                            width: 46.w,
                            height: 46.h,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            height: 6.h,
                          ),
                          Text(
                            '朋友圈',
                            style: TextStyle(
                                color: ColorUtil.color_54342F,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      onTap: () {
                        screenshotType == 0 ? _save(1) : _saveViewPager(1);
                      },
                    ),
                    GestureDetector(
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/qa_share_qq.png',
                            width: 46.w,
                            height: 46.h,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            height: 6.h,
                          ),
                          Text(
                            'QQ',
                            style: TextStyle(
                                color: ColorUtil.color_54342F,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      onTap: () {
                        screenshotType == 0 ? _save(2) : _saveViewPager(2);
                      },
                    ),
                    GestureDetector(
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/qa_share_qzone.png',
                            width: 46.w,
                            height: 46.h,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            height: 6.h,
                          ),
                          Text(
                            '空间',
                            style: TextStyle(
                                color: ColorUtil.color_54342F,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      onTap: () {
                        screenshotType == 0 ? _save(3) : _saveViewPager(3);
                      },
                    ),
                    GestureDetector(
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/qa_share_save.png',
                            width: 46.w,
                            height: 46.h,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(
                            height: 6.h,
                          ),
                          Text(
                            '本地',
                            style: TextStyle(
                                color: ColorUtil.color_54342F,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600),
                          )
                        ],
                      ),
                      onTap: () {
                        screenshotType == 0 ? _save(4) : _saveViewPager(4);
                      },
                    )
                  ],
                )
              ],
            ),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 120.h,
          child: GestureDetector(
            child: Container(
              padding: EdgeInsets.only(right: 12.w, top: 12.h, bottom: 12.h),
              color: Colors.transparent,
              child: Image.asset(
                'assets/images/share_close.png',
                fit: BoxFit.fill,
              ),
            ),
            onTap: () {
              Get.back();
            },
          ),
        )
      ],
    );
  }

  /// 完成
  Widget _buildComplete() {
    return Stack(
      alignment: Alignment.center,
      children: [
        _buildTestPaperComplete(),
        Container(
            width: double.infinity,
            height: 34.h,
            margin: const EdgeInsets.only(top: 10),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/qa_wc_new.png'),
                fit: BoxFit.fill,
              ),
            )),
        Positioned(
            right: 20,
            bottom: 40,
            child: _returnScoreNum("${widget.tacitPictureDetailBean.score}")),
        _returnScoreImg("${widget.tacitPictureDetailBean.score}")
      ],
    );
  }

  /// 阅卷完成
  Widget _buildTestPaperComplete() {
    return Container(
      margin: const EdgeInsets.only(left: 18, right: 18),
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 95.h,
            margin: const EdgeInsets.only(top: 26, bottom: 16),
            padding: const EdgeInsets.only(left: 28, right: 28),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/qa_bg_3.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 160.w,
                      child: Text(
                        '发起人：${getQuestionSetUserName()}',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: ColorUtil.color_845D5B,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'pingfangFont',
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                    Container(
                      width: 160.w,
                      child: Text(
                        '答卷方：${getQuestionAnswerUserName()}',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: ColorUtil.color_845D5B,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'pingfangFont',
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 考试卷
  Widget _buildTestPaper(BuildContext context) {
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              Container(
                width: double.infinity,
                margin: EdgeInsets.only(
                    left: 18, right: 18, bottom: index == 2 ? 10.h : 10),
                padding: const EdgeInsets.only(
                    top: 22, bottom: 30, left: 20, right: 20),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/qa_main_bg2.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.tacitPictureDetailBean.questions!.length > 1
                          ? '第${index + 1}题:    ${widget.tacitPictureDetailBean.questions![index].question}'
                          : '${widget.tacitPictureDetailBean.questions![index].question}',
                      style: TextStyle(
                          fontSize: 16.sp,
                          color: ColorUtil.color_7C565B,
                          fontWeight: FontWeight.w700),
                    ),
                    SizedBox(
                      height: 12.h,
                    ),
                    Wrap(
                      children: _buildWrapList(index),
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 14.h),
                      child: Visibility(
                        visible: widget
                            .tacitPictureDetailBean.questions![index].showTip!,
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/images/draw_wc_img.png',
                              fit: BoxFit.fill,
                              width: 49.w,
                              height: 49.h,
                            ),
                            Container(
                              width: 180.w,
                              height: 42.h,
                              margin: EdgeInsets.only(bottom: 26.h),
                              child: Stack(
                                children: [
                                  Container(
                                    width: 180.w,
                                    height: 33.h,
                                    decoration: const BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage(
                                            'assets/images/draw_wc_tip1.png'),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      widget.tacitPictureDetailBean
                                              .questions![index].answers!
                                              .contains(widget
                                                  .tacitPictureDetailBean
                                                  .questions![index]
                                                  .question)
                                          ? '这题能对全靠我的聪明才智喔'
                                          : '提醒你了都不会，大笨蛋',
                                      style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_7C565B),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0.h,
                                    child: Image.asset(
                                      'assets/images/draw_wc_tip2.png',
                                      fit: BoxFit.fill,
                                    ),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    ClipRect(
                      child: Container(
                        width: 244.w,
                        height: 244.h,
                        decoration: BoxDecoration(
                          color: ColorUtil.color_FAFAFA,
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        child:
                        allPaths.length > index && allPaths[index].isNotEmpty
                            ? Transform.scale(
                          scale: 0.55,
                          child: Container(
                            width: 244.w,
                            height: 244.h,
                            alignment: Alignment.center,
                            child: AnimatedDrawing.paths(
                              debug: DebugOptions(
                                  showViewPort: false,
                                  showBoundingBox: false),
                              allPaths[index],
                              paints: allPaints[index],
                              controller: drawingController,
                              lineAnimation: LineAnimation.oneByOne,
                              scaleToViewport: false,
                              width: 226.w,
                              height: 174.h,
                            ),
                          ),
                        )
                            : const SizedBox(),
                      ),
                    )
                  ],
                ),
              ),
              Positioned(
                left: 14.w,
                child: Image.asset(
                  'assets/images/painting_complete_img.png',
                  fit: BoxFit.fill,
                ),
              ),
            ],
          );
        },
        itemCount: widget.tacitPictureDetailBean.questions!.length,
      ),
    );
  }

  /// 回答列表
  List<Widget> _buildWrapList(int index) {
    List<Widget> wrapList = [];

    wrapList.add(Text(
      "Ta回答:    ",
      style: TextStyle(
        fontSize: 16.sp,
        color: ColorUtil.color_7C565B,
        fontWeight: FontWeight.w700,
      ),
    ));

    for (var answer
        in widget.tacitPictureDetailBean.questions![index].answers!) {
      wrapList.add(Container(
        padding: EdgeInsets.only(top: 2.h, bottom: 1.h),
        margin: EdgeInsets.only(right: 4.w),
        decoration: const BoxDecoration(
          border: Border(
              bottom: BorderSide(width: 1, color: ColorUtil.color_30707070)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              answer,
              style: TextStyle(
                fontSize: 12.sp,
                color: ColorUtil.color_918B86,
              ),
            ),
            SizedBox(width: 4.w),
            Image.asset(
              answer != widget.tacitPictureDetailBean.questions![index].question
                  ? 'assets/images/painting_complete_cuo.png'
                  : 'assets/images/painting_complete_dui.png',
              width: 12.w, // 指定宽度
              height: 12.h, // 指定高度
              fit: BoxFit.contain,
            )
          ],
        ),
      ));
    }

    return wrapList;
  }

  /// 底部图片
  Widget _returnScoreImgBg() {
    return Column(
      children: [
        SizedBox(
          height: 36.h,
        ),
        Image.asset(
          'assets/images/qa_wc_bom.png',
          fit: BoxFit.fill,
        ),
        SizedBox(
          height: 36.h,
        ),
      ],
    );
  }

  /// 成绩图片
  Widget _returnScoreImg(String score) {
    var imgStr = '';
    switch (score) {
      case '100':
        imgStr = 'assets/images/qa_img_3.png';
        break;
      case '80':
        imgStr = 'assets/images/qa_img_4.png';
        break;
      case '60':
        imgStr = 'assets/images/qa_img_5.png';
        break;
      case '40':
        imgStr = 'assets/images/qa_img_6.png';
        break;
      default:
        imgStr = 'assets/images/qa_img_7.png';
        break;
    }
    return Positioned(
      right: 10,
      top: 0,
      child: Image.asset(
        imgStr,
        fit: BoxFit.fill,
      ),
    );
  }

  /// 成绩分数
  Widget _returnScoreNum(String score) {
    var scoreWidget;
    if ((int.tryParse(score) ?? 0) > 0) {
      switch (score.length) {
        case 1:
          scoreWidget = Stack(
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 20, right: 50),
                child: Row(
                  children: [
                    Image.asset(
                      width: 20.w,
                      height: 60.h,
                      _returnScoreFractionImg(int.parse(score)),
                      fit: BoxFit.fitHeight,
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 54,
                child: Image.asset(
                  'assets/images/qa_score_num.png',
                ),
              )
            ],
          );
          break;
        case 2:
          scoreWidget = Stack(
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 20, right: 40),
                child: Row(
                  children: [
                    Image.asset(
                      width: 20.w,
                      height: 60.h,
                      _returnScoreFractionImg(int.parse(score.substring(0, 1))),
                      fit: BoxFit.fitHeight,
                    ),
                    Image.asset(
                      width: 20.w,
                      height: 60.h,
                      _returnScoreFractionImg(int.parse(score.substring(1, 2))),
                      fit: BoxFit.fitHeight,
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 54,
                left: 8,
                child: Image.asset(
                  'assets/images/qa_score_num.png',
                ),
              )
            ],
          );
          break;
        case 3:
          scoreWidget = Stack(
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 20, right: 40),
                child: Row(
                  children: [
                    Image.asset(
                      width: 20.w,
                      height: 60.h,
                      'assets/images/qa_score_num1.png',
                      fit: BoxFit.fitHeight,
                    ),
                    Image.asset(
                      width: 20.w,
                      height: 60.h,
                      'assets/images/qa_score_num0.png',
                      fit: BoxFit.fitHeight,
                    ),
                    Image.asset(
                      width: 20.w,
                      height: 60.h,
                      'assets/images/qa_score_num0.png',
                      fit: BoxFit.fitHeight,
                    )
                  ],
                ),
              ),
              Positioned(
                top: 54,
                left: 20,
                child: Image.asset(
                  'assets/images/qa_score_num.png',
                ),
              )
            ],
          );
          break;
      }
    } else {
      scoreWidget = Stack(
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 20, right: 40),
            child: Row(
              children: [
                Image.asset(
                  width: 20.w,
                  height: 60.h,
                  'assets/images/qa_score_num0.png',
                  fit: BoxFit.fitHeight,
                ),
              ],
            ),
          ),
          Positioned(
            top: 54,
            child: Image.asset(
              'assets/images/qa_score_num.png',
            ),
          )
        ],
      );
    }

    return scoreWidget;
  }

  /// 成绩分数图片
  String _returnScoreFractionImg(int num) {
    var imgStr = '';
    switch (num) {
      case 0:
        imgStr = 'assets/images/qa_score_num0.png';
        break;
      case 1:
        imgStr = 'assets/images/qa_score_num1.png';
        break;
      case 2:
        imgStr = 'assets/images/qa_score_num2.png';
        break;
      case 3:
        imgStr = 'assets/images/qa_score_num3.png';
        break;
      case 4:
        imgStr = 'assets/images/qa_score_num4.png';
        break;
      case 5:
        imgStr = 'assets/images/qa_score_num5.png';
        break;
      case 6:
        imgStr = 'assets/images/qa_score_num6.png';
        break;
      case 7:
        imgStr = 'assets/images/qa_score_num7.png';
        break;
      case 8:
        imgStr = 'assets/images/qa_score_num8.png';
        break;
      case 9:
        imgStr = 'assets/images/qa_score_num9.png';
        break;
    }
    return imgStr;
  }

  /// 截图回
  /// clickType（点击类型）：0微信、1朋友圈、2qq、3空间、4本地
  _save(int clickType) {
    screenshotController
        .capture(delay: const Duration(milliseconds: 50))
        .then((capturedImage) async {
      switch (clickType) {
        case 0:
          widget.onShareWx(capturedImage, null);
          break;
        case 1:
          widget.onShareWxFriend(capturedImage, null);
          break;
        case 2:
          widget.onShareQQ(capturedImage, null);
          break;
        case 3:
          widget.onShareQzone(capturedImage, null);
          break;
        case 4:
          widget.onSave(capturedImage, null);
          break;
      }
    }).catchError((onError) {
      MyToastUtil.showFormalToast(onError);
    });
  }

  /// 获取发起人
  String getQuestionSetUserName() {
    var name = "";
    if (userCenter.user?.code == widget.tacitPictureDetailBean.userCode) {
      name = userCenter.user?.name ?? "";
    } else {
      name = userCenter.user?.other_user?.name ?? "";
    }
    return name;
  }

  /// 获取答题方
  String getQuestionAnswerUserName() {
    var name = "";
    if (userCenter.user?.code == widget.tacitPictureDetailBean.userCode) {
      name = userCenter.user?.other_user?.name ?? "";
    } else {
      name = userCenter.user?.name ?? "";
    }
    return name;
  }

  /// 路径转换
  void startDrawing(int index) {
    final trackJson = widget.tacitPictureDetailBean.questions![index].track;
    if (trackJson == null || trackJson.isEmpty) return;

    var width = 0.0;
    var height = 0.0;
    var trackJsonNew = "";
    if(trackJson.contains("###")){
      final trackJsonList = trackJson.split('###');
      width = double.parse(trackJsonList[0]);
      height = double.parse(trackJsonList[1]);
      trackJsonNew = trackJsonList[2];
    }else{
      trackJsonNew = trackJson;
    }

    // 解析并转换路径
    final pathModels = parseDrawingPaths(trackJsonNew);
    _convertPaths(pathModels, index, width, height);

    // 延迟启动确保UI更新完成
    Future.delayed(Duration.zero, () {
      drawingController.forward();
    });
  }

  /// 解析JSON字符串为DrawingPathModel列表
  List<DrawingPathModel> parseDrawingPaths(String jsonString) {
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((pathJson) {
      // 解析点列表
      final List<Offset> points = (pathJson['points'] as List)
          .map((point) => Offset(
                (point['dx'] as num).toDouble(),
                (point['dy'] as num).toDouble(),
              ))
          .toList();

      // 解析颜色（确保转换为Color）
      final int colorValue = pathJson['color'] ?? 0xFF000000; // 默认黑色
      final Color color = Color(colorValue);

      // 解析线宽（默认4.0）
      final double strokeWidth =
          (pathJson['strokeWidth'] as num?)?.toDouble() ?? 4.0;

      return DrawingPathModel(
        points: points,
        color: color,
        strokeWidth: strokeWidth,
      );
    }).toList();
  }

  /// 转换路径
  void _convertPaths(List<DrawingPathModel> pathModels, int index,  double width, double height) {
    final paths = <Path>[];
    final paints = <Paint>[];

    final double targetWidth = 226.w;
    double scale;
    if(width != 0.0 && height != 0.0){
      final devicePixelRatio = targetWidth / width;
      scale = devicePixelRatio;
    }else{
      scale = 1.0;
    }

    // 转换所有点
    for (final pathModel in pathModels) {
      final path = Path();
      if (pathModel.points.isNotEmpty) {
        // 应用缩放和偏移
        for (int j = 0; j < pathModel.points.length; j++) {
          final startX = (pathModel.points[j].dx) * scale;
          final startY = (pathModel.points[j].dy) * scale;
          if (j == 0) {
            path.moveTo(startX, startY);
            continue;
          }
          path.lineTo(startX, startY);
        }
      }
      paths.add(path);

      final paint = Paint()
        ..color = pathModel.color
        ..strokeWidth = pathModel.strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      paints.add(paint);
    }

    // 确保数组足够大
    while (allPaths.length <= index) {
      allPaths.add([]);
    }
    while (allPaints.length <= index) {
      allPaints.add([]);
    }

    // 更新指定位置的数据
    allPaths[index] = paths;
    allPaints[index] = paints;

    allPaths.refresh();
    allPaints.refresh();
  }

  /// 长图预览布局
  Widget buildLongImageLayout() {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(left: 24, right: 24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(radius),
                child: Screenshot(
                  controller: screenshotController,
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      image: DecorationImage(
                        image: AssetImage('assets/images/qa_bg_new.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 20.h),
                        Text(
                          'Mika你画我猜',
                          style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              color: ColorUtil.color_7C565B),
                        ),
                        Column(
                          children: [
                            _buildComplete(),
                            _buildTestPaper(context),
                            _returnScoreImgBg()
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 140.h,
              )
            ],
          ),
        ),
      ),
    );
  }

  /// ViewPager预览布局
  Widget buildViewPagerLayout() {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(bottom: 140.h),
        child: PageView(
          controller: pageController,
          children: _buildPages(),
          onPageChanged: (index) {
            setState(() {
              currentPage = index;
            });
          },
        ),
      ),
    );
  }

  /// 构建ViewPager所有页面
  List<Widget> _buildPages() {
    return widget.tacitPictureDetailBean.questions!
        .asMap()
        .map((index, question) {
          return MapEntry(
            index,
            Screenshot(
              controller: pageScreenshotControllers[index],
              child: _buildPageContent(index),
            ),
          );
        })
        .values
        .toList();
  }

  /// 构建ViewPager单个页面内容
  Widget _buildPageContent(int pageIndex) {
    return Container(
      margin: const EdgeInsets.only(left: 6, right: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        image: const DecorationImage(
          image: AssetImage('assets/images/qa_bg_new.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 16.h),
          Text(
            'Mika你画我猜',
            style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: ColorUtil.color_7C565B),
          ),
          _buildComplete(),
          _buildTestPaperForPage(pageIndex),
        ],
      ),
    );
  }

  /// 为特定页面构建考试卷内容
  Widget _buildTestPaperForPage(int pageIndex) {
    return Container(
      margin: EdgeInsets.only(left: 18, right: 18, bottom: 10.h),
      padding: const EdgeInsets.only(top: 16, bottom: 16, left: 20, right: 20),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/qa_main_bg2.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '第${pageIndex + 1}题:    ${widget.tacitPictureDetailBean.questions![pageIndex].question}',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: ColorUtil.color_7C565B,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 6.h),
              Wrap(
                children: _buildWrapList(pageIndex),
              ),
              Container(
                margin: EdgeInsets.only(top: 6.h),
                child: Visibility(
                  visible: widget
                      .tacitPictureDetailBean.questions![pageIndex].showTip!,
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/draw_wc_img.png',
                        fit: BoxFit.fill,
                        width: 49.w,
                        height: 49.h,
                      ),
                      Container(
                        width: 180.w,
                        height: 39.h,
                        margin: EdgeInsets.only(bottom: 16.h),
                        child: Stack(
                          children: [
                            Container(
                              width: 180.w,
                              height: 30.h,
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/draw_wc_tip1.png'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                widget.tacitPictureDetailBean
                                        .questions![pageIndex].answers!
                                        .contains(widget.tacitPictureDetailBean
                                            .questions![pageIndex].question)
                                    ? '这题能对全靠我的聪明才智喔'
                                    : '提醒你了都不会，大笨蛋',
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    color: ColorUtil.color_7C565B),
                              ),
                            ),
                            Positioned(
                              bottom: 0.h,
                              child: Image.asset(
                                'assets/images/draw_wc_tip2.png',
                                fit: BoxFit.fill,
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 224.w,
                height: 224.h,
                margin: EdgeInsets.only(
                    top:
                    widget.tacitPictureDetailBean.questions![pageIndex].showTip!
                        ? 0.h
                        : 14.h),
                decoration: BoxDecoration(
                  color: ColorUtil.color_FAFAFA,
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: ClipRect(
                  child: Container(
                    width: 224.w,
                    height: 224.h,
                    decoration: BoxDecoration(
                      color: ColorUtil.color_FAFAFA,
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child:
                    allPaths.length > pageIndex && allPaths[pageIndex].isNotEmpty
                        ? Transform.scale(
                      scale: 0.45,
                      child: Container(
                        width: 224.w,
                        height: 224.h,
                        alignment: Alignment.center,
                        child: AnimatedDrawing.paths(
                          debug: DebugOptions(
                              showViewPort: false, showBoundingBox: false),
                          allPaths[pageIndex],
                          paints: allPaints[pageIndex],
                          controller: drawingController,
                          lineAnimation: LineAnimation.oneByOne,
                          scaleToViewport: false,
                          width: 226.w,
                          height: 174.h,
                        ),
                      ),
                    )
                        : const SizedBox(),
                  ),
                )
              )
            ],
          )
        ],
      ),
    );
  }

  /// 截图
  /// clickType（点击类型）：0保存到本地、1分享到QQ、2分享到微信
  _saveViewPager(int clickType) async {
    showPublicNetWorkProgressDialog();
    drawingController.stop();
    try {
      // 获取当前页码
      final currentPageIndex = pageController.page?.round() ?? 0;

      if (clickType == 0) {
        // 保存本地 - 所有页面
        List<Uint8List> pageImages = [];

        // 遍历所有页面并截图
        for (int i = 0; i < pageScreenshotControllers.length; i++) {
          // 切换到当前页面
          if (i != currentPageIndex) {
            pageController.animateToPage(i,
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut);
            await Future.delayed(const Duration(milliseconds: 100));
          }

          // 截图当前页面
          await Future.delayed(const Duration(milliseconds: 200));
          final imageBytes = await pageScreenshotControllers[i].capture();
          if (imageBytes != null) {
            pageImages.add(imageBytes);
          }
        }

        // 恢复原始页面
        if (currentPageIndex != pageController.page?.round()) {
          pageController.jumpToPage(currentPageIndex);
          await Future.delayed(const Duration(milliseconds: 100));
        }

        // 处理保存本地
        if (pageImages.isNotEmpty) {
          widget.onSave(null, pageImages);
        } else {
          MyToastUtil.showFormalToast('截图失败');
        }
      } else {
        // 分享到QQ或微信 - 只分享当前页
        // 只需要处理当前页
        await Future.delayed(const Duration(milliseconds: 200));
        final currentImage =
            await pageScreenshotControllers[currentPageIndex].capture();

        if (currentImage != null) {
          switch (clickType) {
            case 0:
              widget.onShareWx(currentImage, null);
              break;
            case 1:
              widget.onShareWxFriend(currentImage, null);
              break;
            case 2:
              widget.onShareQQ(currentImage, null);
              break;
            case 3:
              widget.onShareQzone(currentImage, null);
              break;
          }
        } else {
          MyToastUtil.showFormalToast('截图失败');
        }
      }

      closePublicNetWorkProgressDialog();
    } catch (e) {
      closePublicNetWorkProgressDialog();
      MyToastUtil.showFormalToast('截图错误: $e');
    } finally {
      drawingController.forward();
    }
  }
}
