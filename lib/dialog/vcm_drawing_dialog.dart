import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import '../constant/ColorUtil.dart';
import '../route/Routes.dart';
import '../view/tacit/whatTheDoodle/set/painting/bean/drawing_operation_bean.dart';
import '../view/tacit/whatTheDoodle/set/painting/bean/drawing_path_model.dart';
import '../view/tacit/whatTheDoodle/set/painting/widget/drawing_path.dart';

Future<dynamic> showVcmDrawingDialog() {
  return showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      useRootNavigator: true,
      builder: (_) {
        return Material(
          type: MaterialType.transparency,
          child: Center(
            child: PopScope(
                canPop: true,
                child: VcmDrawingDialog()),
          ),
        );
      });
}

/// 图纸工坊绘制弹窗
class VcmDrawingDialog extends StatefulWidget {

  VcmDrawingDialog(
      {Key? key,})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _VcmDrawingDialogState();
  }
}

class _VcmDrawingDialogState extends State<VcmDrawingDialog> with TickerProviderStateMixin{

  /// 状态栏高度
  var statusBarHeight = 0.0;

  /// Lottie控制器
  late AnimationController animationController;

  /// 绘制路径
  List<DrawingOperationBean> undoStack = [];

  /// 动画是否执行完毕
  var isAnimationCompleted = false;

  /// 是否已经绘制过一笔
  bool hasDrawn = false;

  /// 当前正在绘制的路径（用于验证有效绘制）
  DrawingPathModel? _currentPath;

  @override
  void initState() {
    super.initState();
    statusBarHeight = MediaQuery.of(Get.context!).padding.top;

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..forward();
    animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          isAnimationCompleted = true;
        });
      }
    });

  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 800.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          LottieBuilder.asset(
            controller: animationController,
            "assets/lottie/vcm/take_card/data.json",
            repeat: false,
          ),
          Container(
            width: 290.w,
            height: 400.w,
            margin: EdgeInsets.only(bottom: 20.w),
            child: GestureDetector(
              onPanStart: onPanStart,
              onPanUpdate: onPanUpdate,
              onPanEnd: onPanEnd,
              child: CustomPaint(
                painter: DrawingPath(
                  operations: undoStack,
                ),
                size: Size(290.w, 400.h),
                child: Container(),
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 开始绘制
  void onPanStart(DragStartDetails details) {
    if (!_isPointInsidePaintingArea(details.localPosition)) return;
    if (!isAnimationCompleted) return;
    // 检查是否已绘制过
    if (hasDrawn) return;

    setState(() {
      _currentPath = DrawingPathModel(
        points: [_roundOffset(details.localPosition)],
        color: ColorUtil.color_845D5B,
        strokeWidth: 4.0,
      );
      undoStack.add(DrawingOperationBean(_currentPath!));
    });
  }

  /// 绘制中
  void onPanUpdate(DragUpdateDetails details) {
    // 检查绘制状态
    if (undoStack.isEmpty || !isAnimationCompleted || hasDrawn || _currentPath == null) return;
    if (!_isPointInsidePaintingArea(details.localPosition)) return;

    final roundedPoint = _roundOffset(details.localPosition);
    setState(() {
      _currentPath!.points.add(roundedPoint);
    });
  }

  /// 结束绘制
  void onPanEnd(DragEndDetails details) {
    if (!isAnimationCompleted || hasDrawn || _currentPath == null) return;

    // 验证是否为有效绘制（至少包含10个点）
    if (_currentPath!.points.length < 10) {
      // 无效绘制：移除当前路径
      setState(() {
        undoStack.removeLast();
        _currentPath = null;
      });

      return;
    }

    setState(() {
      hasDrawn = true;
      _currentPath = null;
    });

    Future.delayed(const Duration(milliseconds: 200), () {
      Get.back(result: true);
    });
  }

  /// 添加边界检测辅助方法
  bool _isPointInsidePaintingArea(Offset point) {
    return point.dx >= 0 &&
        point.dx <= 290.w &&
        point.dy >= 0 &&
        point.dy <= 400.w;
  }

  /// 四舍五入坐标
  Offset _roundOffset(Offset point) {
    return Offset(double.parse(point.dx.toStringAsFixed(2)),
        double.parse(point.dy.toStringAsFixed(2)));
  }
}