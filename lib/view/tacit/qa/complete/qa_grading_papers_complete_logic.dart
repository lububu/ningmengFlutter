import 'dart:io';
import 'dart:typed_data';

import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/share_util.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../../bean/tacit_questions_complete_bean.dart';
import '../../../../core/permission/permission_util.dart';
import '../../../../dialog/public_dialog.dart';
import '../../../../dialog/qa_share_dialog.dart';
import '../../../../net/api.dart';
import '../../../../user/user_center.dart';
import '../../../../utils/Analytics.dart';
import '../../../../utils/save_to_album.dart';
import 'qa_grading_papers_complete_state.dart';

class QaGradingPapersCompleteLogic extends GetxController {
  final QaGradingPapersCompleteState state = QaGradingPapersCompleteState();

  final UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    ssReportSSEEvent("understand_im", parameters: {"page_name": "阅卷完成页"});
    state.id.value = int.parse(Get.parameters['id'] ?? "0");
    state.isAnswer.value = Get.parameters['isAnswer'] ?? "";
    doHttpAnswerTacitQuestion();
  }

  _reportShareClick(String type) {
    ssReportSSEEvent("share_ck",
        parameters: {"entrance": "你问我猜阅卷完成", "name": type});
  }

  /// 分享截取图片弹出dialog
  void onScreenShot() {
    state.screenshotController
        .capture(delay: const Duration(milliseconds: 10))
        .then((capturedImage) async {
      showQaCompleteDialog(Get.context!, capturedImage!, (image) async {
        // 微信
        _reportShareClick("微信");
        final tempDir = await getTemporaryDirectory();
        final file = File(
            '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
        await file.writeAsBytes(image);
        ShareUtil.ShareImageToWx(file);
      }, (image) async {
        // 朋友圈
        _reportShareClick("朋友圈");
        final tempDir = await getTemporaryDirectory();
        final file = File(
            '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
        await file.writeAsBytes(image);
        ShareUtil.ShareImageToWxFriends(file);
      }, (image) async {
        // QQ
        _reportShareClick("qq");
        final tempDir = await getTemporaryDirectory();
        final file = File(
            '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
        await file.writeAsBytes(image);
        ShareUtil.ShareImageToQQ(file);
      }, (image) async {
        // 空间
        _reportShareClick("qq空间");
        final tempDir = await getTemporaryDirectory();
        final file = File(
            '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
        await file.writeAsBytes(image);
        ShareUtil.ShareImageToQZone(file);
      }, (image) async {
        // 本地
        _reportShareClick("保存");
        SaveToAlbum.onSaveScreenshot(Get.context!, image);
      });
    }).catchError((onError) {
      MyToastUtil.showFormalToast(onError);
    });
  }

  /// 回答是否正确
  bool isCorrect(int index) {
    var isCorrect = false;
    final userAnswerIndex = state.completeBean.value?.answerIndex?[index];
    final correctAnswerIndex =
        state.completeBean.value?.questions?[index]?.answerIndex;

    if (userAnswerIndex != null &&
        correctAnswerIndex != null &&
        userAnswerIndex == correctAnswerIndex) {
      isCorrect = true;
    }
    return isCorrect;
  }

  /// 获取答题详情
  doHttpAnswerTacitQuestion() {
    Api.post((client) {
      return client.tacitQuestionDetail(state.id.value);
    }, isShowDialog: true)
        .then((result) async {
      state.completeBean.value = result;
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
