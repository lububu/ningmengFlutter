import 'dart:collection';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/math_utils.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/net/api.dart';
import 'package:mika/utils/image_file_util.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/phone/widget/share_phone_round.dart';
import 'package:mika/view/phone/widget/widget/custom_pie_chart.dart';
import 'package:mika/view/utils/global_utils.dart';

import '../logic.dart';
import '../state.dart';

///手机转盘
class PhoneRoundWidget extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return PhoneRoundWidgetState();
  }
}

class PhoneRoundWidgetState extends State<PhoneRoundWidget>
    with SingleTickerProviderStateMixin {
  final PhoneLogic logic = Get.put(PhoneLogic());
  final PhoneState state = Get.find<PhoneLogic>().state;

  late AnimationController _rotationController;

  List<PieChartSectionData> sections = [];
  List<String> groupList = [];
  HashMap<String, List<String>> groupData = HashMap();
  bool isRotating = false;
  bool showGroupList = false;
  String title = "";
  String subItem = "";

  ///角度
  double startAngle = 0;
  double endAngle = 0;

  Animation<double>? _animation;

  @override
  void initState() {
    super.initState();

    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    _initSections();
  }

  onSelectGroup(List<String> list) async {
    final count = list.length;
    final radius = 360 / count;
    final color1 = [const Color(0xffFFFBE5), const Color(0xffFFFBE5)];
    final color2 = [const Color(0xffFFDCA3), const Color(0xffFFBEBC)];
    final icon1 = await _createSampleIcon("phone_round_icon_indicator.webp");
    final icon2 = await _createSampleIcon("phone_round_icon_indicator1.webp");
    final sec = <PieChartSectionData>[];
    for (var i = 0; i < count; i++) {
      sec.add(PieChartSectionData(
          value: radius,
          color: (i % 2 == 0) ? color1 : color2,
          icon: (i % 2 == 0) ? icon1 : icon2,
          iconSize: 13.w,
          extra: list[i]));
    }
    setState(() {
      sections = sec;
    });
  }

  _startRotate() {
    if (_rotationController.isAnimating) {
      return;
    }

    // 停止当前动画并重置控制器
    _rotationController.stop();
    _rotationController.reset();

    // 更新起始角度为当前结束角度
    startAngle = endAngle - 720;
    // 设置新的结束角度（可以是任意值）
    endAngle = 720 + Random().nextInt(360).toDouble();
    // 重新创建动画，使用新的起始和结束值
    _animation?.removeStatusListener(statusListener);
    _animation =
        Tween<double>(begin: startAngle.radians, end: endAngle.radians).animate(
      CurvedAnimation(
        parent: _rotationController,
        curve: Curves.easeOut,
      ),
    );

    // 添加状态监听器
    _animation?.addStatusListener(statusListener);

    // 启动动画
    _rotationController.forward();
  }

  statusListener(AnimationStatus status) {
    print("状态:${status}");
    if (status.isCompleted) {
      final oneAngle = 360.0 / sections.length;
      final index = endAngle % 360 / oneAngle;
      setState(() {
        subItem = sections[index.toInt()].extra;
      });
    }
  }

  ///请求数据
  void _initSections() async {
    Api.post((client) => client.listTodoItems()).then((value) {
      print("请求成功:${value}");
      if (value != null) {
        groupList = value.items?.map<String>((e) {
              groupData[e.cate] = e.children;
              return e.cate;
            }).toList() ??
            [];

        selectGroup(groupList.first);
      } else {
        MyToastUtil.showFormalToast("网络请求失败拉");
      }
    }).catchError((e) {
      MyToastUtil.showFormalToast("网络请求失败拉");
    });
  }

  Future<ui.Image> _createSampleIcon(String imgName) async {
    // 创建一个简单的图标示例
    ///获取assets中的图片资源
    final result = await ImageFileUtil.loadImageFromAsset(assetPath(imgName));
    return result;
  }

  ///展示清单列表
  showGroupSelect() {
    if (_rotationController.isAnimating) {
      return;
    }
    setState(() {
      showGroupList = true;
    });
    logic.putPage(PhoneRoundGroupPop(groupList, title, (selectTitle) {
      logic.backPress();
      setState(() {
        showGroupList = false;
      });
      print("选中:${selectTitle}");
      if (selectTitle != null) {
        selectGroup(selectTitle);
      }
    }));
  }

  selectGroup(String selectTitle) {
    print("选中:${selectTitle}");
    setState(() {
      title = selectTitle;
      subItem = "";
    });
    final subItems = groupData[selectTitle];
    if (subItems != null) {
      onSelectGroup(subItems);
    }
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  _share() {
    logic.putPage(SharePhoneRoundWidget(title, subItem, sections, endAngle));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    ever(state.signCount, (count) {
      if (count == 7) {
        _rotationController.repeat();
      } else {
        _rotationController.stop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      fit: StackFit.expand,
      children: [
        Positioned(
            left: 19.w,
            right: 19.w,
            top: 15.w,
            height: 503.w,
            child: Image.asset(
              assetPath("phone_round_iconbg.webp"),
              fit: BoxFit.fill,
            )),
        Positioned(
          bottom: 145.w,
          child: Image.asset(
              fit: BoxFit.fitWidth,
              width: 207.w,
              height: 138.w,
              assetPath("phone_round_icon2.webp")),
        ),
        Positioned(
          top: 77.w,
          child: GestureDetector(
            onTap: () {
              if (fastClick()) {
                return;
              }
              showGroupSelect();
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 2.w,
              children: [
                SizedBox(
                  width: 11.w,
                  height: 6.w,
                ),
                Text(
                  title,
                  style: TextStyle(
                      fontSize: 12.sp,
                      color: const Color(0xff804A41),
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.jcytFont),
                ),
                Transform.rotate(
                  angle: showGroupList ? pi : 0,
                  child: Image.asset(
                      width: 11.w,
                      height: 6.w,
                      assetPath("phone_round_icon_arrow.webp")),
                )
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 180.w,
          left: 80.w,
          right: 80.w,
          child: Text(
            textAlign: TextAlign.center,
            subItem,
            style: TextStyle(
                fontSize: 12.sp,
                color: const Color(0xff903B46),
                fontWeight: FontWeight.w700,
                fontFamily: FontFamily.jnbbhFont),
          ),
        ),
        Positioned(
          top: 136.w,
          child: Image.asset(
              fit: BoxFit.fill,
              width: 236.w,
              height: 236.w,
              assetPath("phone_round_icon1.webp")),
        ),
        Positioned(
          top: 155.w,
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedBuilder(
                animation: _animation ?? _rotationController,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _animation?.value ?? 0.0,
                    child: Stack(
                      children: [
                        SizedBox(
                          width: 198.w,
                          height: 198.w,
                          child: sections.isNotEmpty
                              ? CustomPieChart(
                                  sections: sections,
                                  radius: 99.w,
                                )
                              : const SizedBox(),
                        ),
                        Image.asset(
                            fit: BoxFit.fill,
                            width: 198.w,
                            height: 198.w,
                            assetPath("phone_round_circle.webp"))
                      ],
                    ),
                  );
                },
              ),
              GestureDetector(
                onTap: () {
                  _startRotate();
                },
                child: Image.asset(
                  fit: BoxFit.fill,
                  assetPath("phone_round_icon_go.webp"),
                  width: 61.w,
                  height: 73.w,
                ),
              )
            ],
          ),
        ),
        Positioned(
          top: 106.w,
          child: Image.asset(
              fit: BoxFit.fitWidth,
              width: 114.w,
              assetPath(isRotating
                  ? "phone_round_iconcat_2.webp"
                  : "phone_round_iconcat_1.webp")),
        ),
        Positioned(
          left: 25.w,
          top: 30.w,
          child: GestureDetector(
            onTap: () {
              logic.backPress();
            },
            child: Container(
              padding: EdgeInsets.only(left: 5.w, right: 5.w, top: 6.w),
              child: Image.asset(
                width: 23.w,
                height: 23.w,
                fit: BoxFit.fill,
                assetPath("phone_back_icon.png"),
              ),
            ),
          ),
        ),
        if (subItem.isNotEmpty == true)
          Positioned(
            right: 25.w,
            bottom: 76.w,
            child: GestureDetector(
              onTap: () {
                _share();
              },
              child: Container(
                child: Image.asset(
                  width: 50.w,
                  height: 62.w,
                  fit: BoxFit.fill,
                  assetPath("share_sign.png"),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// 清单列表弹窗
class PhoneRoundGroupPop extends StatefulWidget {
  List<String> groupTitles;
  String selectItem;
  Function(String? selectItem) onSelect;

  PhoneRoundGroupPop(this.groupTitles, this.selectItem, this.onSelect,
      {Key? key})
      : super(key: key);

  @override
  State<PhoneRoundGroupPop> createState() => _PhoneRoundGroupPopState();
}

class _PhoneRoundGroupPopState extends State<PhoneRoundGroupPop> {
  final ScrollController _scrollController = ScrollController();

  @override
  initState() {
    super.initState();
    final selectIndex = widget.groupTitles.indexOf(widget.selectItem);
    if (selectIndex > 4) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final maxScroll = _scrollController.position.maxScrollExtent;
        _scrollController.jumpTo(min(33.w * (selectIndex), maxScroll));
      });
    }
  }

  @override
  dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
        alignment: Alignment.topCenter,
        fit: StackFit.expand,
        children: [
          Positioned(
              left: 19.w,
              right: 19.w,
              top: 15.w,
              height: 503.w,
              child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    widget.onSelect.call(null);
                  },
                  child: Container(
                    color: Colors.transparent,
                    padding: EdgeInsets.only(top: 74.w),
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Color(0x75000000),
                                Color(0x00000000),
                                // Color(0xde634b77),
                              ],
                            ),
                          ),
                          alignment: Alignment.topCenter,
                        ),
                        UnconstrainedBox(
                          child: Container(
                            margin: EdgeInsets.only(top: 8.w),
                            width: 187.w,
                            constraints: BoxConstraints(maxHeight: 200.w),
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                    fit: BoxFit.fill,
                                    image: AssetImage(
                                        assetPath("details_diary_bg.png")))),
                            child: ListView.separated(
                              controller: _scrollController,
                              padding: EdgeInsets.only(top: 5.w, bottom: 5.w),
                              itemBuilder: (BuildContext context, int index) {
                                final word = widget.groupTitles[index];
                                return GestureDetector(
                                  behavior: HitTestBehavior.translucent,
                                  onTap: () {
                                    if (word == widget.selectItem) {
                                      widget.onSelect.call(null);
                                    } else {
                                      widget.onSelect.call(word);
                                    }
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    height: 33.w,
                                    child: Text(
                                      word,
                                      style: TextStyle(
                                          fontSize: (word == widget.selectItem)
                                              ? 14.sp
                                              : 12.sp,
                                          color: (word == widget.selectItem)
                                              ? const Color(0xffED9949)
                                              : const Color(0xffC7A7A2),
                                          fontWeight:
                                              (word == widget.selectItem)
                                                  ? FontWeight.w700
                                                  : FontWeight.w500,
                                          fontFamily: FontFamily.jcytFont),
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                return Container(
                                  padding:
                                      EdgeInsets.only(left: 22.w, right: 22.w),
                                  child: Dash(
                                    direction: Axis.horizontal,
                                    // 横向虚线
                                    length: 138.w,
                                    dashLength: 3,
                                    dashThickness: 1,
                                    dashColor: const Color(0xffE8E7E7),
                                  ),
                                );
                              },
                              itemCount: widget.groupTitles.length,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ))),
        ]);
  }
}
