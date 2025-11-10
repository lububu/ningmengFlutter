import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/tacit/actAndGuess/act_detail_result_page/view.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';
import 'package:screenshot/screenshot.dart';

import '../../../../../constant/ColorUtil.dart';
import '../../../../../core/utils/my_toast_util.dart';
import '../../../../../user/user_center.dart';
import '../../../../../utils/Analytics.dart';
import '../../chat_items/GroupChatBase.dart';
import '../../utils/chatFactory.dart';
import 'chat_audio_message.dart';
import 'chat_audio_message_for_rong.dart';

showActAndGuessShareDialog(
    BuildContext context,
    int score,
    String date,
    String actorName,
    String guesserName,
    String question,
    List<String> answers,
    List<RCIMIWMessage> messages,
    bool isActor,
    Function(List<Uint8List>) onShareWx,
    Function(List<Uint8List>) onShareWxFriend,
    Function(List<Uint8List>) onShareQQ,
    Function(List<Uint8List>) onShareQzone,
    Function(List<Uint8List>) onSave) {
  showDialog(
      context: context,
      barrierDismissible: true,
      useSafeArea: false,
      barrierColor: ColorUtil.color_373633,
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: PopScope(
              canPop: true,
              child: ActAndGuessShareDialog(score, date, actorName, guesserName,
                  question, answers, messages, isActor,
                  onShareQQ: onShareQQ,
                  onShareWx: onShareWx,
                  onSave: onSave,
                  onShareWxFriend: onShareWxFriend,
                  onShareQzone: onShareQzone)),
        );
      });
}

/// 你演我猜分享弹窗
class ActAndGuessShareDialog extends StatefulWidget {
  Function(List<Uint8List>) onShareWx;
  Function(List<Uint8List>) onShareWxFriend;
  Function(List<Uint8List>) onShareQQ;
  Function(List<Uint8List>) onShareQzone;
  Function(List<Uint8List>) onSave;

  int score;
  String date;
  String actorName;
  String guesserName;
  String question;
  List<String> answers;
  List<RCIMIWMessage> messages;
  bool isActor;

  ActAndGuessShareDialog(
      this.score,
      this.date,
      this.actorName,
      this.guesserName,
      this.question,
      this.answers,
      this.messages,
      this.isActor,
      {required this.onShareQQ,
      required this.onShareWx,
      required this.onSave,
      required this.onShareWxFriend,
      required this.onShareQzone,
      Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _ActAndGuessShareDialogState();
  }
}

class _ActAndGuessShareDialogState extends State<ActAndGuessShareDialog>
    with SingleTickerProviderStateMixin {
  final ScreenshotController screenshotController = ScreenshotController();
  var radius = 22.0;
  final userCenter = Get.find<UserManager>();

  /// ViewPager需要的控制器和所需截图控制器列表
  late PageController pageController;
  List<ScreenshotController> pageScreenshotControllers = [];

  /// ViewPager当前页码
  var currentPage = 0;

  /// SVG播放动画控制器
  late AnimationController drawingController;

  /// 截图类型 0：长图 1：ViewPager
  var screenshotType = 0;

  List<Widget> chatWidgetList = [];

  List<GlobalKey> keys = [];
  List<List<Widget>> pageList = [];
  var statusBarHeight = 0.0;

  @override
  void initState() {
    super.initState();
    ssReportSSEEvent("share_im", parameters: {
      "entrance": "Mika你演我猜阅卷完成",
    });
    // 初始化ViewPager控制器和所需截图控制器
    pageController = PageController(viewportFraction: 0.9);
    drawingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 0),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      calHeight();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 在此处安全访问 MediaQuery
    setState(() {
      statusBarHeight = MediaQuery.of(context).padding.top;
    });
  }

  calHeight() async {
    final msg = widget.messages.reversed.toList();
    for (var i = 0; i < msg.length; i++) {
      Widget? widget = _createMessage(i, msg);
      if (widget != null) {
        (widget as GroupChatBase).forShare = true;
        chatWidgetList.add(widget);
      }
    }
    var pageWidget = <Widget>[];
    pageList.clear();
    pageList.add(pageWidget);
    var pageTotalHeight = 0.0;
    var pageHeight = 280.w;
    for (var i = 0; i < msg.length; i++) {
      Widget? widget = _createMessage(i, msg);
      if (widget != null) {
        (widget as GroupChatBase).forShare = true;
        final size = await measureWidget(Container(
          width: 320.w,
          child: widget,
        ));
        print(
            "分页测算:${size}  ${pageTotalHeight}  ${identityHashCode(pageWidget)}");
        if (pageTotalHeight == 0 ||
            (pageTotalHeight + size.height <= pageHeight)) {
          pageWidget.add(widget);
          pageTotalHeight += size.height;
        } else {
          pageHeight = 350.w;
          pageWidget = <Widget>[];
          pageTotalHeight = size.height;
          pageWidget.add(widget);
          pageList.add(pageWidget);
        }
      }
    }
    print("分页完成：${pageList}");
    setState(() {
      chatWidgetList = chatWidgetList;
      pageList = pageList;
    });
  }

  Future<Size> measureWidget(Widget widget) async {
    final GlobalKey key = GlobalKey();
    final RenderBox renderBox;

    // 临时添加到 Overlay
    OverlayEntry entry = OverlayEntry(
      builder: (context) => Positioned(
        left: -10000, // 移出屏幕外避免闪烁
        child: Offstage(
          // 不显示但参与布局
          offstage: true,
          child: RepaintBoundary(
            key: key,
            child: widget,
          ),
        ),
      ),
    );

    Overlay.of(context).insert(entry);
    await Future.delayed(Duration(milliseconds: 50)); // 等待下一帧渲染完成

    renderBox = key.currentContext?.findRenderObject() as RenderBox;
    final size = renderBox.size;
    entry.remove(); // 立即移除
    return size;
  }

  Future<Uint8List?> widgetToImageBytes(Widget widget,
      {double pixelRatio = 3.0}) async {
    // 创建一个离屏的 RenderRepaintBoundary
    final repaintBoundary = RenderRepaintBoundary();
    final renderView = RenderView(
      child: RenderPositionedBox(
        alignment: Alignment.center,
        child: repaintBoundary,
      ),
      configuration: ViewConfiguration(
        physicalConstraints: BoxConstraints(minWidth: 1080), // 控件的实际大小
        devicePixelRatio: pixelRatio,
      ),
      view: WidgetsBinding.instance.platformDispatcher.views.first,
    );

    // 创建一个 PipelineOwner 来驱动渲染
    final pipelineOwner = PipelineOwner();
    pipelineOwner.rootNode = renderView;
    final buildOwner = BuildOwner(focusManager: FocusManager());
    final renderElement = RenderObjectToWidgetAdapter<RenderBox>(
      container: repaintBoundary,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: widget,
      ),
    ).attachToRenderTree(buildOwner);

    // 布局 & 绘制
    buildOwner.buildScope(renderElement);
    buildOwner.finalizeTree();
    pipelineOwner.flushLayout();
    pipelineOwner.flushCompositingBits();
    pipelineOwner.flushPaint();

    // 确保渲染完成
    await Future.delayed(const Duration(milliseconds: 50));

    // 验证渲染状态
    if (repaintBoundary.debugNeedsPaint) {
      throw StateError('Render object still needs paint');
    }
    // 生成图片
    final image = await repaintBoundary.toImage(pixelRatio: pixelRatio);

    print("组件大小:${image.width}  ${image.height}");
    final byteData = await image.toByteData(format: ImageByteFormat.png);
    return byteData?.buffer.asUint8List();
  }

  @override
  void dispose() {
    super.dispose();
    drawingController.dispose();
    pageController.dispose();
    keys.forEach((key) {});
    keys.clear();
  }

  Widget? _createMessage(int index, List<RCIMIWMessage> messages) {
    print("创建消息");
    final message = messages[index];
    final lastMessage =
        index < (messages.length - 1) ? messages[index + 1] : null;
    if (message is RCIMIWCustomMessage) {
      final type = message.fields?["type"];
      //这儿语音消息不可点击
      if (type == "RC:HQVCMsg") {
        return ActChatAudioMessageForDetail(message, lastMessage: lastMessage);
      }
    }
    if (message is RCIMIWVoiceMessage) {
      return ActChatAudioMessageForDetailRong(message,
          lastMessage: lastMessage);
    }
    return ChatFactory.createActMessageWidget(message,
        lastMessage: lastMessage, showReadSataus: false);
  }

  _getPageScreenshotController(int page) {
    if (pageScreenshotControllers.length > page) {
      return pageScreenshotControllers[page];
    }
    final controller = ScreenshotController();
    pageScreenshotControllers.add(controller);
    return controller;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        Get.back();
      },
      child: Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              // 固定顶部栏
              Container(
                margin: EdgeInsets.only(
                    left: 24, right: 24, top: 5 + statusBarHeight),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    (pageList.length > 1)
                        ? Text(
                            screenshotType == 0
                                ? '长图预览'
                                : '分页预览（${currentPage + 1}/${pageList.length}）',
                            style:
                                TextStyle(fontSize: 12.sp, color: Colors.white),
                          )
                        : SizedBox(
                            height: 28.h,
                          ),
                    if (pageList.length > 1)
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
                ),
              ),
              SizedBox(height: 20.h),
              Expanded(
                  child: GestureDetector(
                onTap: () {},
                child: Container(
                  child: screenshotType == 0
                      ? buildLongImageLayout()
                      : buildViewPagerLayout(),
                ),
              )),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: GestureDetector(
              onTap: () {},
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
          ),
          Positioned(
              right: 0,
              bottom: 120.w,
              child: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  child: Image.asset(
                      width: 27.w,
                      height: 27.w,
                      fit: BoxFit.fill,
                      assetPath("phone_dialog_close.webp")),
                ),
              ))
        ],
      ),
    );
  }

  /// 底部图片
  Widget _buildCardBottom() {
    return Column(
      children: [
        SizedBox(
          height: 6.h,
        ),
        Image.asset(
          'assets/images/qa_wc_bom.png',
          fit: BoxFit.fill,
        ),
        SizedBox(
          height: 6.h,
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
    return Image.asset(
      imgStr,
      fit: BoxFit.fill,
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
                margin: const EdgeInsets.only(bottom: 20, right: 40),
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
  /// clickType（点击类型）：0保存到本地、1分享到QQ、2分享到微信
  _save(int clickType) {
    screenshotController
        .capture(delay: const Duration(milliseconds: 50))
        .then((capturedImage) async {
      if (capturedImage == null) {
        MyToastUtil.showFormalToast("图片生成似乎出错拉，再试试呢");
        return;
      }
      switch (clickType) {
        case 0:
          widget.onShareWx([capturedImage]);
          break;
        case 1:
          widget.onShareWxFriend([capturedImage]);
          break;
        case 2:
          widget.onShareQQ([capturedImage]);
          break;
        case 3:
          widget.onShareQzone([capturedImage]);
          break;
        case 4:
          widget.onSave([capturedImage]);
          break;
      }
    }).catchError((onError) {
      MyToastUtil.showFormalToast(onError);
    });
  }

  /// 长图预览布局
  Widget buildLongImageLayout() {
    return Container(
      height: double.maxFinite,
      child: Transform.scale(
        alignment: Alignment.topCenter,
        scale: 0.9,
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
                          'Mika你演我猜',
                          style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              color: ColorUtil.color_7C565B),
                        ),
                        Column(
                          children: [
                            _buildCardOne(),
                            _buildCardTwo(context, chatWidgetList),
                            _buildCardBottom()
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 100.w,
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardTwoForPager(
    BuildContext context,
    List<Widget> chartList,
  ) {
    return Stack(
      children: [
        Positioned(
            top: 6,
            left: 15,
            right: 15,
            bottom: 18,
            child: Container(
              padding: const EdgeInsets.only(
                  top: 21, bottom: 30, left: 25, right: 25),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  // centerSlice: Rect.fromLTRB(90, 90, 120, 150),
                  image: AssetImage('assets/images/qa_main_bg2test.png'),
                  fit: BoxFit.fill,
                ),
              ),
              alignment: Alignment.topLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(
                    '题目:${widget.question}',
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorUtil.color_7C565B,
                        fontWeight: FontWeight.w700),
                  ),
                  SizedBox(
                    height: 8.h,
                  ),
                  Wrap(
                    children: _buildWrapList(),
                  ),
                  Expanded(
                      child: Container(
                    clipBehavior: Clip.hardEdge,
                    padding: EdgeInsets.only(bottom: 10.w),
                    constraints: const BoxConstraints(minHeight: 200),
                    margin: EdgeInsets.only(top: 11.h),
                    decoration: BoxDecoration(
                      color: const Color(0xfffafafa),
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: Transform.scale(
                      scale: 1,
                      alignment: Alignment.topCenter,
                      child: Column(
                        children: chartList,
                      ),
                    ),
                  ))
                ],
              ),
            )),
        Container(
          margin: EdgeInsets.only(left: 10),
          alignment: Alignment.topLeft,
          child: Image.asset(
            width: 35.w,
            height: 35.w,
            'assets/images/act_result_card_2_indicator.webp',
            fit: BoxFit.fill,
          ),
        ),
      ],
    );
  }

  Widget _buildCardTwo(BuildContext context, List<Widget> chartList,
      {double? listHeight}) {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 7, left: 18, right: 18),
          padding:
              const EdgeInsets.only(top: 22, bottom: 30, left: 30, right: 30),
          decoration: const BoxDecoration(
            image: DecorationImage(
              centerSlice: Rect.fromLTRB(90, 90, 120, 150),
              image: AssetImage('assets/images/qa_main_bg2test.png'),
              fit: BoxFit.fill,
            ),
          ),
          alignment: Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '题目:${widget.question}',
                style: TextStyle(
                    fontSize: 16.sp,
                    color: ColorUtil.color_7C565B,
                    fontWeight: FontWeight.w700),
              ),
              SizedBox(
                height: 12.h,
              ),
              Wrap(
                children: _buildWrapList(),
              ),
              Container(
                width: 284.w,
                constraints: BoxConstraints(minHeight: 200),
                margin: EdgeInsets.only(top: 20.h),
                decoration: BoxDecoration(
                  color: const Color(0xfffafafa),
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Column(
                  children: chartList,
                ),
              )
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.only(left: 10),
          alignment: Alignment.topLeft,
          child: Image.asset(
            width: 39.w,
            height: 39.w,
            'assets/images/act_result_card_2_indicator.webp',
            fit: BoxFit.fill,
          ),
        ),
      ],
    );
  }

  /// ViewPager预览布局
  Widget buildViewPagerLayout() {
    return Container(
      alignment: Alignment.topCenter,
      child: AspectRatio(
        aspectRatio: 310 / 491,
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

  /// 回答列表
  List<Widget> _buildWrapList() {
    List<Widget> wrapList = [];

    wrapList.add(Text(
      widget.isActor ? "Ta回答：" : "我回答：",
      style: TextStyle(
        fontSize: 14.sp,
        color: ColorUtil.color_7C565B,
        fontWeight: FontWeight.w700,
      ),
    ));

    for (var answer in widget.answers) {
      wrapList.add(Container(
        padding: EdgeInsets.only(top: 2.h, bottom: 1.h),
        margin: EdgeInsets.only(right: 12.w),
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
                fontSize: 11.sp,
                color: ColorUtil.color_918B86,
              ),
            ),
            SizedBox(width: 4.w),
            Image.asset(
              (answer != widget.question)
                  ? 'assets/images/painting_complete_cuo.png'
                  : 'assets/images/painting_complete_dui.png',
              width: 14.w, // 指定宽度
              height: 14.h, // 指定高度
              fit: BoxFit.contain,
            )
          ],
        ),
      ));
    }

    return wrapList;
  }

  /// 创建第一个卡片
  Widget _buildCardOne() {
    return Stack(
      alignment: Alignment.center,
      children: [
        _buildCrad1(),
        Container(
            width: double.infinity,
            height: 34.h,
            margin: const EdgeInsets.only(top: 10),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/qa_wc_new.png'),
                fit: BoxFit.fill,
              ),
            ))
      ],
    );
  }

  Widget _buildCrad1() {
    return Container(
      margin: const EdgeInsets.only(left: 18, right: 18),
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 95.h,
            margin: const EdgeInsets.only(top: 16, bottom: 16),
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
                    Text(widget.date,
                        style: TextStyle(
                          color: ColorUtil.color_999999,
                          fontSize: 11.sp,
                        )),
                    SizedBox(
                      height: 8.h,
                    ),
                    Container(
                      child: Text(
                        '发起人：${widget.actorName}',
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
                    Container(
                      child: Text(
                        '答卷方：${widget.guesserName}',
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
          Positioned(
            right: 60.w,
            top: 0,
            bottom: 0,
            child: Container(
                alignment: Alignment.center,
                child: returnScoreNum("${widget.score}")),
          ),
          Positioned(
              right: 0, top: 14, child: _returnScoreImg("${widget.score}"))
        ],
      ),
    );
  }

  /// 构建ViewPager所有页面
  List<Widget> _buildPages() {
    return pageList
        .asMap()
        .map((index, question) {
          if (index == 0) {
            return MapEntry(
              index,
              Screenshot(
                controller: _getPageScreenshotController(index),
                child: Transform.scale(
                  alignment: Alignment.topCenter,
                  scale: 0.98,
                  child: _buildPageFirstStyle(index),
                ),
              ),
            );
          }
          return MapEntry(
            index,
            Screenshot(
              controller: _getPageScreenshotController(index),
              child: Transform.scale(
                  alignment: Alignment.topCenter,
                  scale: 0.98,
                  child: _buildPageContent(index)),
            ),
          );
        })
        .values
        .toList();
  }

  ///创建第一个页面样式
  _buildPageFirstStyle(int index) {
    return AspectRatio(
      aspectRatio: 9 / 16,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          color: Colors.white,
          image: const DecorationImage(
            image: AssetImage('assets/images/qa_bg_new.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            SizedBox(height: 20.h),
            Text(
              'Mika你演我猜',
              style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorUtil.color_7C565B),
            ),
            _buildCardOne(),
            Expanded(
                child: Container(
              child: _buildCardTwoForPager(
                context,
                pageList.first,
              ),
            ))
          ],
        ),
      ),
    );
  }

  /// 构建ViewPager单个页面内容
  Widget _buildPageContent(int pageIndex) {
    return Container(
      margin: const EdgeInsets.only(left: 6, right: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        image: const DecorationImage(
          image: AssetImage('assets/images/qa_bg_new.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Stack(
        children: [
          Container(
            color: Colors.transparent,
          ),
          Positioned(
              top: 20.h,
              left: 0,
              right: 0,
              bottom: 45.w,
              child: _buildCardTwoForPager(context, pageList[pageIndex])),
          if (pageIndex == pageList.length - 1)
            Positioned(
                right: 50.w,
                bottom: 80.w,
                child: _returnScoreNum("${widget.score}")),
          if (pageIndex == pageList.length - 1)
            Positioned(
                right: 20.w,
                bottom: 120.w,
                child: _returnScoreImg("${widget.score}")),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              alignment: Alignment.center,
              height: 60,
              child: Image.asset(
                'assets/images/qa_wc_bom.png',
                fit: BoxFit.fill,
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 截图
  /// clickType（点击类型）：0保存到本地、1分享到QQ、2分享到微信
  _saveViewPager(int clickType) async {
    showPublicNetWorkProgressDialog();

    // 1. 存储当前页面
    final currentPage = pageController.page?.round() ?? 0;

    // 3. 暂停动画
    drawingController.stop();

    try {
      // 4. 初始化截图的图片列表
      List<Uint8List> pageImages = [];

      final imageBytes = await pageScreenshotControllers[currentPage].capture();
      if (imageBytes != null) {
        pageImages.add(imageBytes);
      }
      // 7. 根据操作类型处理图片
      if (pageImages.isNotEmpty) {
        switch (clickType) {
          case 0:
            widget.onShareWx(pageImages);
            break;
          case 1:
            widget.onShareWxFriend(pageImages);
            break;
          case 2:
            widget.onShareQQ(pageImages);
            break;
          case 3:
            widget.onShareQzone(pageImages);
            break;
          case 4:
            widget.onShareWx(pageImages);
            break;
        }
        closePublicNetWorkProgressDialog();
      } else {
        MyToastUtil.showFormalToast('截图失败');
      }
    } catch (e) {
      MyToastUtil.showFormalToast('截图错误: $e');
    } finally {
      // 8. 恢复设置
      drawingController.forward();
    }
  }
}
