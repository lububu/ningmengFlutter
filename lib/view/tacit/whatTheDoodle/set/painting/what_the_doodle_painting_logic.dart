import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../../../../../app.dart';
import '../../../../../bean/picture_question_bean.dart';
import '../../../../../bean/picture_question_set_bean.dart';
import '../../../../../bean/what_the_doodle_bean.dart';
import '../../../../../dialog/public_dialog.dart';
import '../../../../../event/home_refresh_event.dart';
import '../../../../../message/message_manager.dart';
import '../../../../../net/api.dart';
import '../../../../../route/Routes.dart';
import '../../../../../utils/Analytics.dart';
import '../../../../../utils/task_utils.dart';
import 'bean/drawing_operation_bean.dart';
import 'bean/drawing_path_model.dart';
import 'what_the_doodle_painting_state.dart';

class WhatTheDoodlePaintingLogic extends GetxController {
  final WhatTheDoodlePaintingState state = WhatTheDoodlePaintingState();

  /// 重绘通知器
  final repaintNotifier = ValueNotifier(0);

  @override
  void onInit() {
    super.onInit();
    ssReportSSEEvent("tacit_draw_im", parameters: {"page_name": "出题页(绘制题)"});
    showPaintingDialog("开始画画...");
    initPenData();
    receiveQuestion();
    Future.delayed(const Duration(milliseconds: 1500), () {
      closePaintingDialog();
    });
  }

  @override
  void onClose() {
    reset();
    super.onClose();
  }

  /// 恢复绘制相关数据
  void reset() {
    state.undoStack.clear();
    state.redoStack.clear();
    state.snapshotBeforeClear.clear();
    state.currentColor.value = 0xFF3C3C3C;
    state.currentSize.value = 5;
    selectColor(0);
    selectSize(0);
    switchOption(0);

    state.undoStack.refresh();
    state.redoStack.refresh();
    state.snapshotBeforeClear.refresh();
  }

  /// 接收传进来的数据
  void receiveQuestion() {
    state.pictureQuestionSetBean.value.isSolicited =
        bool.parse(Get.parameters['isAgree'] ?? "true");

    if (Get.arguments != null) {
      final data = Get.arguments['pictureQuestions'];
      if (data is List<PictureQuestionItems>) {
        state.pictureQuestions.value = data;
        state.currentQuestionIndex.value = 1;
      }
    }
  }

  /// 初始化画笔颜色和粗细数据
  void initPenData() {
    state.penColors.value
        .add(WhatTheDoodleColorBean(color: 0xFF3C3C3C, isSelect: true));
    state.penColors.value
        .add(WhatTheDoodleColorBean(color: 0xFFE98C7D, isSelect: false));
    state.penColors.value
        .add(WhatTheDoodleColorBean(color: 0xFFF2CB8A, isSelect: false));
    state.penColors.value
        .add(WhatTheDoodleColorBean(color: 0xFFFBE891, isSelect: false));
    state.penColors.value
        .add(WhatTheDoodleColorBean(color: 0xFF72AB5C, isSelect: false));
    state.penColors.value
        .add(WhatTheDoodleColorBean(color: 0xFF5CAB8D, isSelect: false));
    state.penColors.value
        .add(WhatTheDoodleColorBean(color: 0xFF8EBDF1, isSelect: false));
    state.penColors.value
        .add(WhatTheDoodleColorBean(color: 0xFFC9B3F4, isSelect: false));
    state.penColors.value
        .add(WhatTheDoodleColorBean(color: 0xFFFFFFFF, isSelect: false));

    state.penSizes.value.add(WhatTheDoodleSizeBean(size: 5, isSelect: true));
    state.penSizes.value.add(WhatTheDoodleSizeBean(size: 7, isSelect: false));
    state.penSizes.value.add(WhatTheDoodleSizeBean(size: 10, isSelect: false));
    state.penSizes.value.add(WhatTheDoodleSizeBean(size: 13, isSelect: false));
    state.penSizes.value.add(WhatTheDoodleSizeBean(size: 14, isSelect: false));
    state.penSizes.value.add(WhatTheDoodleSizeBean(size: 18, isSelect: false));
  }

  /// 选择画笔颜色
  void selectColor(int index) {
    state.penColors.forEach((item) {
      item.isSelect = false;
    });
    state.penColors.value[index].isSelect = true;
    state.currentColor.value = state.penColors.value[index].color!;
    state.penColors.refresh();
  }

  /// 切换选项
  void switchOption(int type) {
    state.currentType.value = type;
  }

  /// 选择画笔粗细
  void selectSize(int index) {
    state.penSizes.forEach((item) {
      item.isSelect = false;
    });
    state.penSizes.value[index].isSelect = true;
    state.currentSize.value = state.penSizes.value[index].size!;
    state.currentSizeIndex.value = index + 1;
    state.penSizes.refresh();
  }

  /// 开始绘制
  void onPanStart(DragStartDetails details) {
    // 在开始新绘制前清除可能的清空操作
    /*if (state.undoStack.isNotEmpty && state.undoStack.last.isClear) {
      state.undoStack.removeLast();
      state.snapshotBeforeClear.clear();
    }*/
// 检测是否在绘制区域内
    if (!_isPointInsidePaintingArea(details.localPosition)) return;

    final roundedPoint = _roundOffset(details.localPosition);
    final newPath = DrawingPathModel(
      points: [roundedPoint],
      color: Color(state.currentColor.value),
      strokeWidth: state.currentSize.value.toDouble(),
    );

    // 新操作时清空重做栈
    state.redoStack.clear();
    state.undoStack.add(DrawingOperationBean(newPath));
    _triggerRepaint();
  }

  /// 绘制中
  void onPanUpdate(DragUpdateDetails details) {
    if (state.undoStack.isEmpty) return;
    // 检测是否在绘制区域内
    if (!_isPointInsidePaintingArea(details.localPosition)) return;
    final roundedPoint = _roundOffset(details.localPosition);
    state.undoStack.last.path?.points.add(roundedPoint);
    _triggerRepaint();
  }

  /// 结束绘制
  void onPanEnd(DragEndDetails details) {
    _triggerRepaint();
  }

  /// 添加边界检测辅助方法
  bool _isPointInsidePaintingArea(Offset point) {
    return point.dx >= 0 &&
        point.dx <= state.paintingAreaWidth &&
        point.dy >= 0 &&
        point.dy <= state.paintingAreaHeight;
  }

  /// 清空绘制（清空画板内容）
  void clear() {
    // 仅当有内容时才执行清空
    if (state.undoStack.isNotEmpty && state.undoStack.last.isClear == false) {
      // 保存当前状态作为清空前的快照
      state.snapshotBeforeClear.assignAll(state.undoStack);

      // 添加一个特殊的清除标记
      state.undoStack.clear();
      state.undoStack.add(DrawingOperationBean.clearOperation());
    }
    _triggerRepaint();
  }

  /// 上一步（返回上一步操作）
  void previousStep() {
    if (state.undoStack.isNotEmpty) {
      final operation = state.undoStack.removeLast();

      // 如果是清空操作，则恢复快照
      if (operation.isClear) {
        if (state.snapshotBeforeClear.isNotEmpty) {
          state.undoStack.addAll(state.snapshotBeforeClear);
          state.snapshotBeforeClear.clear();
        }
      } else {
        state.redoStack.add(operation);
      }

      _triggerRepaint();
    }
  }

  /// 撤销（撤回上一步操作）
  void revoke() {
    if (state.redoStack.isNotEmpty) {
      final operation = state.redoStack.removeLast();
      state.undoStack.add(operation);
      _triggerRepaint();
    }
  }

  /// 在其他需要重绘的地方
  void _triggerRepaint() {
    repaintNotifier.value++;
  }

  /// 四舍五入坐标
  Offset _roundOffset(Offset point) {
    return Offset(double.parse(point.dx.toStringAsFixed(2)),
        double.parse(point.dy.toStringAsFixed(2)));
  }

  /// 导出当前绘图为路径列表
  List<DrawingPathModel> exportDrawing() {
    return state.undoStack
        .where((op) => !op.isClear && op.path != null)
        .map((op) {
      // 对每个路径的点列表进行间隔采样
      final List<Offset> sampledPoints = [];
      for (int i = 0; i < op.path!.points.length; i += 2) {
        if (i < op.path!.points.length) {
          sampledPoints.add(op.path!.points[i]);
        }
      }

      // 确保至少保留起点和终点
      if (sampledPoints.isEmpty && op.path!.points.isNotEmpty) {
        sampledPoints.add(op.path!.points.first);
        if (op.path!.points.length > 1) {
          sampledPoints.add(op.path!.points.last);
        }
      }

      return DrawingPathModel(
        points: sampledPoints,
        color: op.path!.color,
        strokeWidth: op.path!.strokeWidth,
      );
    }).toList();

    /*return state.undoStack
        .where((op) => !op.isClear && op.path != null)
        .map((op) => DrawingPathModel(
      points: op.path!.points,
      color: op.path!.color,
      strokeWidth: op.path!.strokeWidth,
    )).toList();*/
  }

  /// 计算所有路径的边界
  Rect calculateDrawingBounds() {
    if (state.undoStack.isEmpty) return Rect.zero;

    double minX = double.infinity;
    double minY = double.infinity;
    double maxX = double.negativeInfinity;
    double maxY = double.negativeInfinity;

    for (final op in state.undoStack) {
      if (op.isClear || op.path == null || op.path!.points.isEmpty) continue;

      for (final point in op.path!.points) {
        if (point.dx < minX) minX = point.dx;
        if (point.dy < minY) minY = point.dy;
        if (point.dx > maxX) maxX = point.dx;
        if (point.dy > maxY) maxY = point.dy;
      }
    }

    /// 添加一些内边距
    return Rect.fromLTRB(minX - 10, minY - 10, maxX + 10, maxY + 10);
  }

  /// 提交画图
  void commit() {
    final paths = exportDrawing();
    if (paths.isEmpty) {
      // 没有可预览的绘图内容
      MyToastUtil.showFormalToast('请留下你的大作吧');
      return;
    }

    final bounds = calculateDrawingBounds();
    if (bounds.isEmpty) {
      // 无法计算绘图边界
      return;
    }

    // _toPathsJson(paths);

    state.pictureList.add(PictureQuestionSetItem(
        state.pictureQuestions[state.currentQuestionIndex.value - 1].id!,
        state.pictureQuestions[state.currentQuestionIndex.value - 1].question!,
        state.pictureQuestions[state.currentQuestionIndex.value - 1].isUp!,
        state.pictureQuestions[state.currentQuestionIndex.value - 1].tip!,
        state.pictureQuestions[state.currentQuestionIndex.value - 1].fish ?? 0,
        state.pictureQuestions[state.currentQuestionIndex.value - 1].title!,
        "${226.w}###${174.h}###${_toPathsJson(paths)}"));

    if (state.pictureList.length < state.pictureQuestions.length) {
      showPaintingDialog("下一题...");
      reset();
      _triggerRepaint();
      state.currentQuestionIndex.value = state.currentQuestionIndex.value + 1;
      Future.delayed(const Duration(milliseconds: 1500), () {
        closePaintingDialog();
      });
    } else {
      showPaintingDialog("出题中~");
      state.pictureQuestionSetBean.value.questions = state.pictureList;
      Api.post((client) {
        return client.confirmTacitPictures(state.pictureQuestionSetBean.value);
      }).then((result) async {
        try {
          closePaintingDialog();
          final questionNames = state.pictureQuestionSetBean.value.questions!
              .map((item) => item.question)
              .toList();
          final questionsParam = questionNames.join(';');
          ssReportSSEEvent("tacit_draw_suc", parameters: {
            "num": state.pictureQuestionSetBean.value.questions?.length,
            "question_names": questionsParam
          });

          finishTask("tacit_picture");
          MyToastUtil.showFormalToast('出题成功辣');
          MessageManager.syncStatusMessage(MessageManager.MESSAGE_DRAW_SET);
          App.eventBus.fire(RefreshTacitEvent());
          App.eventBus.fire(PaintingPageRefreshEvent());
          onBack();
        } catch (e) {
          print(e);
          ssReportSSEEvent("painting_exception",
              parameters: {"msg": e.toString()});
        }
      }).catchError((e) {
        if (e is RequestFailException) {
          MyToastUtil.showFormalToast(e.msg);
        } else {
          MyToastUtil.showFormalToast('网络请求出错辣~');
        }
      });
    }
  }

  List<Map<String, dynamic>> _convertPathsToJson(List<DrawingPathModel> paths) {
    return paths.map((pathModel) {
      return {
        'points': pathModel.points
            .map((point) => {'dx': point.dx, 'dy': point.dy})
            .toList(),
        'color': pathModel.color.value,
        'strokeWidth': pathModel.strokeWidth,
      };
    }).toList();
  }

  String _toPathsJson(List<DrawingPathModel> paths) {
    final jsonData = _convertPathsToJson(paths);
    final jsonString = jsonEncode(jsonData);
    const maxLength = 1000; // 每段最大长度
    for (var i = 0; i < jsonString.length; i += maxLength) {
      final end = (i + maxLength < jsonString.length)
          ? i + maxLength
          : jsonString.length;
      print("----${jsonString.substring(i, end)}");
    }

    return jsonString;
  }

  void onBack() {
    // Get.until((route) => Get.currentRoute == Routes.tacitPage);
    Get.back();
    Get.back();
    Get.back();
  }
}
