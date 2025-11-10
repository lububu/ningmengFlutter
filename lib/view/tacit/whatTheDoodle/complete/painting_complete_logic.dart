import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/animation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../core/utils/my_toast_util.dart';
import '../../../../core/widget/datetime_picker/date_format.dart';
import '../../../../dialog/painting_share_dialog.dart';
import '../../../../net/api.dart';
import '../../../../user/user_center.dart';
import '../../../../utils/Analytics.dart';
import '../../../../utils/save_to_album.dart';
import '../../../../utils/share_util.dart';
import '../bean/animated_path.dart';
import '../set/painting/bean/drawing_path_model.dart';
import 'painting_complete_state.dart';

class PaintingCompleteLogic extends GetxController
    with GetSingleTickerProviderStateMixin {
  final PaintingCompleteState state = PaintingCompleteState();
  final userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    ssReportSSEEvent("tacit_draw_im", parameters: {"page_name": "阅卷完成页"});
    state.id.value = int.parse(Get.parameters['id'] ?? '0');
    state.drawingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 0),
    );
    doHttpGetPictureDetail();
  }

  @override
  void onClose() {
    super.onClose();
    state.drawingController.dispose();
  }

  /// 获取你画我猜详情
  void doHttpGetPictureDetail() {
    Api.post((client) {
      return client.tacitPictureDetail(state.id.value);
    }).then((result) async {
      state.tacitPictureDetailBean.value = result;
      state.pictureQuestions.value =
          state.tacitPictureDetailBean.value!.questions!;
      state.currentUserCode.value =
          state.tacitPictureDetailBean.value!.userCode!;
      state.currentScore.value = state.tacitPictureDetailBean.value!.score!;

      for (var i = 0; i < state.pictureQuestions.length; i++) {
        startDrawing(i);
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        print(e.toString());
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 获取发起人
  String getQuestionSetUserName() {
    var name = "";
    if (userCenter.user?.code == state.currentUserCode.value) {
      name = userCenter.user?.name ?? "";
    } else {
      name = userCenter.user?.other_user?.name ?? "";
    }
    return name;
  }

  /// 获取答题方
  String getQuestionAnswerUserName() {
    var name = "";
    if (userCenter.user?.code == state.currentUserCode.value) {
      name = userCenter.user?.other_user?.name ?? "";
    } else {
      name = userCenter.user?.name ?? "";
    }
    return name;
  }

  /// 路径转换
  void startDrawing(int index) {
    final trackJson = state.pictureQuestions[index].track;
    if (trackJson == null || trackJson.isEmpty) return;

    var width = 0.0;
    var height = 0.0;
    var trackJsonNew = "";
    if (trackJson.contains("###")) {
      final trackJsonList = trackJson.split('###');
      width = double.parse(trackJsonList[0]);
      height = double.parse(trackJsonList[1]);
      trackJsonNew = trackJsonList[2];
    } else {
      trackJsonNew = trackJson;
    }

    // 解析并转换路径
    final pathModels = parseDrawingPaths(trackJsonNew);
    _convertPaths(pathModels, index, width, height);

    // 延迟启动确保UI更新完成
    Future.delayed(Duration.zero, () {
      state.drawingController.forward();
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
  void _convertPaths(List<DrawingPathModel> pathModels, int index, double width,
      double height) {
    // 转换所有点
    final paths = <Path>[];
    final paints = <Paint>[];
    final animatedPaths = <AnimatedPath>[];

    final double targetWidth = 226.w;
    double scale;
    if (width != 0.0 && height != 0.0) {
      final devicePixelRatio = targetWidth / width;
      scale = devicePixelRatio;
    } else {
      scale = 1.0;
    }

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

      // 创建画笔（保持原始属性）
      final paint = Paint()
        ..color = pathModel.color
        ..strokeWidth = pathModel.strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      paints.add(paint);

      // 创建动画路径对象
      animatedPaths.add(AnimatedPath(
        path: path,
        paint: paint,
        progress: 0.0,
      ));
    }

    // 确保数组足够大
    while (state.allPaths.length <= index) {
      state.allPaths.add([]);
    }
    while (state.allPaints.length <= index) {
      state.allPaints.add([]);
    }

    // 更新指定位置的数据
    state.allPaths[index] = paths;
    state.allPaints[index] = paints;

    state.allPaths.refresh();
    state.allPaints.refresh();
  }

  _reportShareClick(String type) {
    ssReportSSEEvent("share_ck",
        parameters: {"entrance": "你画我猜阅卷完成", "name": type});
  }

  /// 分享
  void onShowShare() {
    showPaintingShareDialog(Get.context!, state.tacitPictureDetailBean.value!,
        (image, images) async {
          // 微信
          _reportShareClick("微信");
          final tempDir = await getTemporaryDirectory();
          final file = File(
              '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
          await file.writeAsBytes(image);
          ShareUtil.ShareImageToWx(file);
    }, (image, images) async {
      // 朋友圈
          _reportShareClick("朋友圈");
          final tempDir = await getTemporaryDirectory();
          final file = File(
              '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
          await file.writeAsBytes(image);
          ShareUtil.ShareImageToWxFriends(file);
    }, (image, images) async {
          // QQ
          _reportShareClick("qq");
          final tempDir = await getTemporaryDirectory();
          final file = File(
              '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
          await file.writeAsBytes(image);
          ShareUtil.ShareImageToQQ(file);
    }, (image, images) async {
          // 空间
          _reportShareClick("qq空间");
          final tempDir = await getTemporaryDirectory();
          final file = File(
              '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
          await file.writeAsBytes(image);
          ShareUtil.ShareImageToQZone(file);
    }, (image, images) async {
      // 本地
      _reportShareClick("保存");
      MyToastUtil.showFormalToast("保存成功辣~");
      if (image != null) {
        SaveToAlbum.onSaveScreenshot(Get.context!, image);
      } else if (images != null) {
        for (final img in images) {
          SaveToAlbum.onSaveScreenshot(Get.context!, img);
        }
      }
    });
  }
}
