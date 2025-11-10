import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/utils/Analytics.dart';

import '../../../bean/game_bean.dart';
import '../../../core/audio/audio_player_util.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../core/utils/my_sp_util.dart';
import '../../../dialog/interaction_game_hint_dialog.dart';
import '../../../dialog/interaction_game_share_dialog.dart';
import '../../../dialog/painting_hint_text_dialog.dart';
import '../../../dialog/public_dialog.dart';
import '../../../main.dart';
import '../../../net/api.dart';
import '../../../user/user_center.dart';
import '../../../utils/save_to_album.dart';
import '../../../utils/share_util.dart';
import 'guess_phrase_state.dart';

class GuessPhraseLogic extends GetxController {
  final GuessPhraseState state = GuessPhraseState();
  final UserManager userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.inBaby.value = userCenter.user?.inBaby() == true;
    doHttpGetGameDetail();
  }

  @override
  void onClose() {
    state.inputController.dispose();
    state.inputFocusNode.dispose();
    super.onClose();
  }

  /// 获取游戏信息（emoji猜成语）
  doHttpGetGameDetail({bool isEasy = false}) {
    final guessGameBean = MySPUtil.get("guessGameBean");
    if(null == guessGameBean){
      Api.post((client) {
        return client.getGuessQuestion("riddle",isEasy ? isEasy : null);
      }, isShowDialog: true).then((result) async {
        ssReportSSEEvent("guess_reply_im",parameters: {"type":"emoji猜成语","answer":result?.answer});
        if(isEasy){
          ssReportSSEEvent("ad_award_get",parameters: {"advertising_name":"emoji猜成语换题","award":"换一换"});
        }
        state.gameBean.value = result;

        String guessGameBeanJson = json.encode(state.gameBean.value);
        MySPUtil.set("guessGameBean", guessGameBeanJson);
      }).catchError((e) {
        if (e is RequestFailException) {
          MyToastUtil.showFormalToast(e.msg);
        } else {
          MyToastUtil.showFormalToast('网络请求出错辣~');
        }
      });
    }else{
      final guessGameBeanMap = json.decode(guessGameBean);
      state.gameBean.value = GameBean.fromJson(guessGameBeanMap);
      state.isAtLeastOnce.value = state.gameBean.value!.answerNum > 0;
    }
  }

  /// 设置文字框内容
  setText() {
    if (state.ordinaryAnswer.value.isNotEmpty) {
      if(state.ordinaryAnswer.value.length == 1){
        state.textList[0] =
            state.ordinaryAnswer.value.substring(0, 1);
      }else if(state.inputController.value.text.length == 2){
        state.textList[0] =
            state.ordinaryAnswer.value.substring(0, 1);
        state.textList[1] =
            state.ordinaryAnswer.value.substring(1, 2);
      }else if(state.inputController.value.text.length == 3){
        state.textList[0] =
            state.ordinaryAnswer.value.substring(0, 1);
        state.textList[1] =
            state.ordinaryAnswer.value.substring(1, 2);
        state.textList[2] =
            state.ordinaryAnswer.value.substring(2, 3);
      }else if(state.inputController.value.text.length == 4){
        state.textList[0] =
            state.ordinaryAnswer.value.substring(0, 1);
        state.textList[1] =
            state.ordinaryAnswer.value.substring(1, 2);
        state.textList[2] =
            state.ordinaryAnswer.value.substring(2, 3);
        state.textList[3] =
            state.ordinaryAnswer.value.substring(3, 4);
      }else{
        state.textList[0] =
            state.ordinaryAnswer.value.substring(0, 1);
        state.textList[1] =
            state.ordinaryAnswer.value.substring(1, 2);
        state.textList[2] =
            state.ordinaryAnswer.value.substring(2, 3);
        state.textList[3] =
            state.ordinaryAnswer.value.substring(3, 4);
      }
      state.textList.refresh();
    }
  }

  /// 提交答案
  void submitAnswer(){
    if(state.inputController.value.text.isNotEmpty){
      state.isSubmit.value = true;
      state.gameBean.update((value) {
        value!.answerNum += 1;
      },);
      String guessGameBeanJson = json.encode(state.gameBean.value);
      MySPUtil.set("guessGameBean", guessGameBeanJson);
      doHttpAnswerGuessQuestion();
    }else{
      MyToastUtil.showFormalToast('请输入你的答案哦~');
    }
  }

  /// 记录用户答题记录
  doHttpAnswerGuessQuestion() {
    Api.post((client) {
      return client.answerGuessQuestionNew(state.gameBean.value!.id!,state.inputController.value.text);
    }).then((result) async {
      if(state.inputController.value.text == state.gameBean.value?.answer){
        answerCorrect();
      }else{
        answerError();
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 答案正确
  void answerCorrect(){
    AudioPlayerUtil.play("audio/interaction_game_correct/correct.mp3");
    state.answerType.value = 2;
    MySPUtil.remove("guessGameBean");
    Future.delayed(const Duration(milliseconds: 2000), () {
      ssReportSSEEvent("guess_suc",parameters: {"type":"emoji猜成语","answer": state.gameBean.value?.answer,"over":true});
      Get.back(result: {"isCorrect":"correct","id":state.gameBean.value?.id, "answer":state.gameBean.value?.answer ?? ""});
    });
  }

  /// 答案错误
  void answerError(){
    AudioPlayerUtil.play("audio/interaction_game_error/error.mp3");
    state.answerType.value = 1;
    state.isAtLeastOnce.value = true;
    if(state.gameBean.value!.answerNum == state.answerNum){
      MySPUtil.remove("guessGameBean");
      Future.delayed(const Duration(milliseconds: 2000), () {
        state.isSubmit.value = false;
        ssReportSSEEvent("guess_suc",parameters: {"type":"emoji猜成语","answer": state.gameBean.value?.answer,"over":false});
        Get.back(result: {"isCorrect":"error", "id":state.gameBean.value?.id, "answer":state.gameBean.value?.answer ?? ""});
      });
    }else{
      Future.delayed(const Duration(milliseconds: 2000), () {
        state.inputAnswer.value = "";
        state.ordinaryAnswer.value = "";
        state.answerType.value = 0;
        state.inputController.text = "";
        state.textList[0] = "";
        state.textList[1] = "";
        state.textList[2] = "";
        state.textList[3] = "";
        state.textList.refresh();
        state.isSubmit.value = false;
      });
    }
  }

  /// 获取mika图片
  String getMikaImg() {
    var img = "";
    if (state.inBaby.value) {
      img = 'assets/images/game_answer_yr_img.png';
    } else {
      switch (userCenter.user?.mika?.level) {
        case 1:
          img = 'assets/images/game_answer_youer_img.png';
          break;
        case 2:
          img = 'assets/images/game_answer_sn_img.png';
          break;
        case 3:
          img = 'assets/images/game_answer_qn_img.png';
          break;
      }
    }
    return img;
  }

  /// 分享
  Future<void> onClickShare() async {
    if(!state.isSubmit.value){
      state.answerType.value = 0;
      showShareElement(false);

      await Future.delayed(const Duration(milliseconds: 100));

      state.screenshotController
          .capture(delay: const Duration(milliseconds: 10))
          .then((capturedImage) async {
        showInteractionGameShareDialog(Get.context!, capturedImage!, 'guess', state.gameBean.value!.isGetHint == false ? '' : state.gameBean.value!.mikaTip!, (image) async {
          // 微信
          _reportShareClick('微信');
          final path = await SaveToAlbum.saveImageToPrivateDir(image);
          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToWx(File(path!));
          }
        }, (image) async {
          // 微信朋友圈
          _reportShareClick('朋友圈');
          final path = await SaveToAlbum.saveImageToPrivateDir(image);
          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToWxFriends(File(path!));
          }
        }, (image) async {
          // QQ
          _reportShareClick('qq');
          final path = await SaveToAlbum.saveImageToPrivateDir(image);
          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToQQ(File(path!));
          }
        }, (image) async {
          // QQ空间
          _reportShareClick('qq空间');
          final path = await SaveToAlbum.saveImageToPrivateDir(image);
          if (path?.isNotEmpty == true) {
            ShareUtil.ShareImageToQZone(File(path!));
          }
        }, (image) async {
          // 本地
          _reportShareClick('保存');
          SaveToAlbum.onSaveScreenshot(Get.context!, image);
        }, endAction: (msg){
          showShareElement(true);
        });
      }).catchError((onError) {
        MyToastUtil.showFormalToast(onError);
      });
    }
  }

  _reportShareClick(String type) {
    ssReportSSEEvent("share_ck", parameters: {"entrance": "emoji猜成语", "name": type});
  }

  /// 分享时隐藏或显示对应元素
  void showShareElement(bool isShow) {
    state.isShowElement.value = isShow;
  }

  /// 提示
  void onClickHint() {
    if(!state.isSubmit.value){
      if(state.gameBean.value!.isGetHint == false){
        // 未获得过提示
        showInteractionGameHintDialog("emoji猜成语换题",(returnType, returnCount) async { // returnType：0看广告、returnType：1给小鱼干
          if(returnType == 0){
            state.inputController.text = "";
            state.inputFocusNode.unfocus();

            state.isSubmit.value = false;
            state.answerType.value = 0;
            state.isAtLeastOnce.value = false;
            state.inputAnswer.value = "";
            state.ordinaryAnswer.value = "";
            state.textList[0] = "";
            state.textList[1] = "";
            state.textList[2] = "";
            state.textList[3] = "";
            state.textList.refresh();

            MySPUtil.remove("guessGameBean");

            doHttpGetGameDetail(isEasy: true);
          }else{
            if(globalStoreData.fishCount.value < returnCount){
              MyToastUtil.showFormalToast('小鱼干不足，你要不然还是自己猜猜？');
            }else{
              final netData = await Api.post((client) {
                return client.spendFish(returnCount, "emoji猜成语求助小Mika");
              }).catchError((e){
                print(e.toString());
              });
              final fish = netData?.fish;
              if (fish != null) {
                ssReportSSEEvent("resource_change", parameters: {
                  "change_reason": "emoji猜成语小抄",
                  "change_name": "小鱼干",
                  "change_type": "消耗",
                  "change_number": returnCount,
                });
                state.gameBean.update((value) {
                  value!.isGetHint = true;
                },);
                String guessGameBeanJson = json.encode(state.gameBean.value);
                MySPUtil.set("guessGameBean", guessGameBeanJson);
                userCenter.modifyFish(fish);
                showHintTextDialog(state.gameBean.value!.mikaTip!);
              }
            }
          }
        });
      }else{
        // 获得过提示
        showHintTextDialog(state.gameBean.value!.mikaTip!);
      }
    }
  }
}
