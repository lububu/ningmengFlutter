import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/view/tacit/performance/performance_view_logic.dart';
import 'package:mika/view/tacit/question/question_logic.dart';
import 'package:mika/view/tacit/speak/speak_logic.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../app.dart';
import '../../bean/tacit_main_bean.dart';
import '../../bean/tacit_questions_bean.dart';
import '../../core/utils/my_toast_util.dart';
import '../../event/home_refresh_event.dart';
import '../../event/message_event.dart';
import '../../main.dart';
import '../../net/api.dart';
import '../../route/Routes.dart';
import '../../user/user_center.dart';
import '../../utils/Analytics.dart';
import '../contact/contact_logic.dart';
import 'draw/draw_logic.dart';
import 'tacit_state.dart';

class TacitLogic extends GetxController with GetTickerProviderStateMixin {
  final TacitState state = TacitState();
  final GlobalKey headerKey = GlobalKey();
  final userCenter = Get.find<UserManager>();
  var targetCode = "";

  @override
  void onInit() {
    super.onInit();

    ssReportSSEEvent("tacit_im");

    state.sourceIndex.value = int.parse(Get.parameters["sourceIndex"] ?? "0");

    state.pageController = PageController(initialPage: state.pageCount.value);

    targetCode = userCenter.user?.other_user?.code ?? "";

    // 刷新默契首页数据
    state.refreshTacitSubscription =
        App.eventBus.on<RefreshTacitEvent>().listen((event) {
      doHttpTacitMainData(isRefresh: true);
    });

    state.subscription = App.eventBus.on<FreshEvent>().listen((event) {
      if (event.message.targetId == state.newPerformId.value.toString() || event.message.targetId == state.newAudioGroupId.value) {
        getUnreadMessageCount();
      }
    });

    doHttpTacitMainData();
  }

  @override
  void onClose() {
    super.onClose();
    state.refreshTacitSubscription.cancel();
    state.subscription.cancel();
    state.scrollController.dispose();
    state.pageController.dispose();
  }

  /// 切换tab
  void onCheckTab(int index) {
    state.pageCount.value = index;
    state.pageController.jumpToPage(index);
    if (state.pageCount.value == 0 && state.isFirst.value) {
      state.isFirst.value = false;
      Get.put(PerformanceViewLogic()).onPerformRefresh();
    }
  }

  /// 切换Tab请求接口
  void onCheckTabToPage(int index) {
    state.pageCount.value = index;
    switch (index) {
      case 0:
        Get.put(PerformanceViewLogic()).onPerformRefresh();
        break;
      case 1:
        Get.put(DrawLogic()).onPictureRefresh();
        break;
      case 2:
        Get.put(SpeakLogic()).onSpeakRefresh();
        break;
      case 3:
        Get.put(QuestionLogic()).onQuestionRefresh();
        break;
    }
  }

  /// 获取默契首页数据
  /// 是否是回调刷新
  void doHttpTacitMainData({bool isRefresh = false}) {
    final isCurrent = Get.rawRoute?.settings.name == Routes.tacitPage;
    Api.post((client) => client.geTacitData(), isShowDialog: isCurrent)
        .then((result) {
      if (result == null) return;

      state.tacitMainBean.value = result;
      final items = result.items;

      if (!isRefresh) {
        setViewPagerIndex();
      }
      onClickPerformStatus();
      onClickPictureStatus();
      onClickSpeakStatus();
      onClickQuestionStatus();

      // 重置正确率
      state.myRightRate.value = 0;
      state.otherRightRate.value = 0;

      // 你演我猜、你说我猜 获取未读消息数量ID
      state.newPerformId.value = result.newPerform?.id ?? 0;
      state.newAudioGroupId.value = result.newAudio?.groupId ?? '0';

      getUnreadMessageCount();

      if (items != null && items.isNotEmpty) {
        final myItem = items
            .firstWhereOrNull((item) => userCenter.user?.code == item.userCode);
        final otherItem = items
            .firstWhereOrNull((item) => userCenter.user?.code != item.userCode);

        // 计算正确率设置已回答数据
        void calculateRate(TacitMainItem? item, bool isMine) {
          if (item == null) return;
          final total = item.total ?? 0;
          if (total <= 0) return;

          final correct = item.correct ?? 0;
          final rate = (correct / total * 100).round();
          if (isMine) {
            state.myTotal.value = total;
            state.myRightRate.value = rate;
          } else {
            state.otherRightRate.value = rate;
            state.otherTotal.value = total;
          }
        }

        calculateRate(myItem, true);
        calculateRate(otherItem, false);

        // 默契值
        var totalQuestions = (myItem?.total ?? 0) + (otherItem?.total ?? 0);
        if (totalQuestions == 0) {
          return;
        }
        final totalCorrect = (myItem?.correct ?? 0) + (otherItem?.correct ?? 0);
        state.tacitValue.value = (totalCorrect / totalQuestions * 100).round();
      }
    }).catchError((e, stackTrace) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 你演我猜按钮状态
  void onClickPerformStatus() {
    // 双方无可答的题
    if (null == state.tacitMainBean.value!.newPerform) {
      state.performDayStatus.value = 3;
    } else {
      // 对方出题，己方未完成
      if (state.tacitMainBean.value!.newPerform!.userCode !=
          userCenter.user?.code) {
        if (state.tacitMainBean.value!.newPerform!.status == 0) {
          state.performDayStatus.value = 1;
        } else {
          state.performDayStatus.value = 3;
        }
      }

      // 己方出题，对方未完成
      if (state.tacitMainBean.value!.newPerform!.userCode ==
          userCenter.user?.code) {
        if (state.tacitMainBean.value!.newPerform!.status == 0) {
          state.performDayStatus.value = 2;
        } else {
          state.performDayStatus.value = 3;
        }
      }
    }
  }

  /// 你画我猜按钮状态
  void onClickPictureStatus() {
    // 双方无可答的题
    if (null == state.tacitMainBean.value!.newPicture) {
      state.pictureDayStatus.value = 3;
    } else {
      // 对方出题，己方未完成
      if (state.tacitMainBean.value!.newPicture!.userCode !=
          userCenter.user?.code) {
        if (state.tacitMainBean.value!.newPicture!.status == 0) {
          state.pictureDayStatus.value = 1;
        } else {
          state.pictureDayStatus.value = 3;
        }
      }

      // 己方出题，对方未完成
      if (state.tacitMainBean.value!.newPicture!.userCode ==
          userCenter.user?.code) {
        if (state.tacitMainBean.value!.newPicture!.status == 0) {
          state.pictureDayStatus.value = 2;
        } else {
          state.pictureDayStatus.value = 3;
        }
      }
    }
  }

  /// 你说我猜按钮状态
  void onClickSpeakStatus() {
    /// 双方无可答的题
    if (null == state.tacitMainBean.value!.newAudio) {
      state.speakDayStatus.value = 3;
    } else {
      // 对方出题
      if (state.tacitMainBean.value!.newAudio!.userCode !=
          userCenter.user?.code) {
        if (state.tacitMainBean.value!.newAudio!.status == 0) {
          // 己方未完成
          state.speakDayStatus.value = 1;
        } else {
          // 己方已完成
          state.speakDayStatus.value = 3;
        }
      }

      // 己方出题，对方未完成
      if (state.tacitMainBean.value!.newAudio!.userCode ==
          userCenter.user?.code) {
        if (state.tacitMainBean.value!.newAudio!.status == 0) {
          // 对方未完成
          state.speakDayStatus.value = 2;
        } else {
          // 对方已完成
          state.speakDayStatus.value = 3;
        }
      }
    }
  }

  /// 你问我猜按钮状态
  void onClickQuestionStatus() {
    /// 双方无可答的题
    if (null == state.tacitMainBean.value!.newQuestion) {
      state.questionDayStatus.value = 3;
    } else {
      // 对方出题
      if (state.tacitMainBean.value!.newQuestion!.userCode !=
          userCenter.user?.code) {
        if (state.tacitMainBean.value!.newQuestion!.status == 0) {
          // 己方未完成
          state.questionDayStatus.value = 1;
        } else {
          // 己方已完成
          state.questionDayStatus.value = 3;
        }
      }

      // 己方出题，对方未完成
      if (state.tacitMainBean.value!.newQuestion!.userCode ==
          userCenter.user?.code) {
        if (state.tacitMainBean.value!.newQuestion!.status == 0) {
          // 对方未完成
          state.questionDayStatus.value = 2;
        } else {
          // 对方已完成
          state.questionDayStatus.value = 3;
        }
      }
    }
  }

  /// 点击你演我猜
  void onClickPerformMenu() {
    Future.delayed(const Duration(milliseconds: 1000), () {
      switch (state.performDayStatus.value) {
        case 1:

          ///去答题
          Get.toNamed(
            Routes.actAndGuess,
            preventDuplicates: false,
            arguments: state.tacitMainBean.value!.newPerform,
            parameters: {"needFresh": "true"},
          );
          break;
        case 2:

          ///去表演
          Get.toNamed(
            Routes.actAndGuess,
            preventDuplicates: false,
            arguments: state.tacitMainBean.value!.newPerform,
            parameters: {"needFresh": "true"},
          );
          break;
        case 3:

          ///去出题
          Get.toNamed(Routes.actAndGuessTypeSelect);
          break;
      }
    });
  }

  /// 点击你画我猜
  void onClickPictureMenu() {
    Future.delayed(const Duration(milliseconds: 1000), () {
      switch (state.pictureDayStatus.value) {
        case 1:

          ///去答题
          Get.toNamed(Routes.whatTheDoodleAnswerPage, parameters: {
            "id": "${state.tacitMainBean.value!.newPicture!.id}"
          });
          break;
        case 2:

          ///催一催
          sendMessage('快来答题！');
          break;
        case 3:

          ///去出题
          Get.toNamed(Routes.whatTheDoodleSelectNumPage);
          break;
      }
    });
  }

  /// 点击你说我猜
  void onClickSpeakMenu() {
    Future.delayed(const Duration(milliseconds: 1000), () {
      switch (state.speakDayStatus.value) {
        case 1:
        case 2:

          final id = state.tacitMainBean.value?.newAudio?.id;
          if (id != null) {
            Get.toNamed(Routes.sayAndGuessPage, arguments: id);
          }
          break;
        case 3:

          ///去出题
          Get.toNamed(Routes.sayAndGuessCreate);
          break;
      }
    });
  }

  /// 点击你问我猜
  void onClickQuestionMenu() {
    Future.delayed(const Duration(milliseconds: 1000), () {
      switch (state.questionDayStatus.value) {
        case 1:

          ///去答题
          Api.post((client) {
            return client.tacitQuestionDetail(
                state.tacitMainBean.value!.newQuestion!.id!);
          }, isShowDialog: true)
              .then((result) async {
            final bean = TacitQuestionsItem(
                state.tacitMainBean.value!.newQuestion!.id!,
                0,
                0,
                '',
                result!.questions,
                0,
                '',
                [],
                '');
            Get.toNamed(Routes.qaAnswer, arguments: bean);
          }).catchError((e) {
            if (e is RequestFailException) {
              MyToastUtil.showFormalToast(e.msg);
            } else {
              MyToastUtil.showFormalToast('网络请求出错辣~');
            }
          });
          break;
        case 2:

          ///催一催
          sendMessage('快来答题！');
          break;
        case 3:

          ///去出题
          Get.toNamed(Routes.qaSetQuestion);
          break;
      }
    });
  }

  /// 发送消息
  void sendMessage(String word) async {
    RCIMIWTextMessage? message = await App.engine?.createTextMessage(
      RCIMIWConversationType.private,
      targetCode,
      null,
      'word',
    );
    if (message == null) {
      MyToastUtil.showFormalToast("消息发送失败");
      return;
    }
    openChat(parameters: {"msg": word});
  }

  /// ViewPager显示下标初始化
  void setViewPagerIndex() {
    final bean = state.tacitMainBean.value;
    // 你演我猜
    final perform = bean?.newPerform;
    // 你画我猜
    final picture = bean?.newPicture;
    // 你说我猜
    final speak = bean?.newAudio;
    // 你问我猜
    final question = bean?.newQuestion;

    int index = 0;

    if (perform == null) {
      if (picture != null) {
        index = 1;
      } else if (speak != null) {
        index = 2;
      } else if (question != null) {
        index = 3;
      }
    }

    if (state.sourceIndex.value != 0) {
      onCheckTab(state.sourceIndex.value);
    } else {
      onCheckTab(index);
    }
  }

  /// 获取未读消息数量
  void getUnreadMessageCount(){
    // 你演我猜未读消息数量
    if (state.newPerformId.value != 0) {
      App.engine?.getUnreadCount(
          RCIMIWConversationType.group, state.newPerformId.value.toString(), null,
          callback: IRCIMIWGetUnreadCountCallback(
              onSuccess: (int? count) {
                globalStoreData.newPerformUnreadNum.value = count ?? 0;
              },
              onError: (int? code) {}));
    }

    // 你说我猜未读消息数量
    if (state.newAudioGroupId.value != '0') {
      App.engine?.getUnreadCount(
          RCIMIWConversationType.group, state.newAudioGroupId.value, null,
          callback: IRCIMIWGetUnreadCountCallback(
              onSuccess: (int? count) {
                globalStoreData.sayAndGuessUnreadNum.value = count ?? 0;
              },
              onError: (int? code) {}));
    }
  }
}
