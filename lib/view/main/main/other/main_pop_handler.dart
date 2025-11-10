import 'dart:convert';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/app.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/constant/copywriting.dart';
import 'package:mika/main.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/view/main/other/baby/mika_born.dart';

import '../../../../bean/message_bean.dart';
import '../../../../bean/mika_festivals_bean.dart';
import '../../../../bean/sign_contract_result.dart';
import '../../../../constant/ColorUtil.dart';
import '../../../../core/utils/app_config.dart';
import '../../../../core/utils/date_util.dart';
import '../../../../core/utils/my_sp_util.dart';
import '../../../../core/utils/my_toast_util.dart';
import '../../../../dialog/gain_rewards_dialog.dart';
import '../../../../dialog/greet_dialog.dart';
import '../../../../dialog/grow_footprint_dialog.dart';
import '../../../../dialog/mika_full_month_dialog.dart';
import '../../../../dialog/mika_full_month_real_dialog.dart';
import '../../../../dialog/mika_full_week_dialog.dart';
import '../../../../dialog/positive_review_dialog.dart';
import '../../../../event/home_refresh_event.dart';
import '../../../../event/message_event.dart';
import '../../../../net/api.dart';
import '../../../../route/Routes.dart';

class MainPopHandler {
  List<Awards> mAwards = [];
  final UserManager userCenter = Get.find<UserManager>();

  ///@param keepOne 保留一个相同奖励
  addAward(Awards award, {bool keepOne = false}) {
    print("添加奖励弹窗1");
    if (keepOne && _isAdded(award)) {
      return;
    }
    mAwards.add(award);
    _shortPriority();
    scheduleShowNext();
  }

  _isAdded(Awards award) {
    if (_currentShowAward != null && _currentShowAward!.type == award.type) {
      return true;
    }
    return mAwards.firstWhereOrNull((element) => element.type == award.type) !=
        null;
  }

  _shortPriority() {
    print("弹窗队列:${jsonEncode(mAwards)}");
    mAwards.sort((o1, o2) => (o2.priority - o1.priority));
    print("弹窗队列排序后:${jsonEncode(mAwards)}");
  }

  ///@param keepOne 保留一个相同奖励
  addAwards(List<Awards> awards, {bool keepOne = false}) {
    print("添加奖励弹窗2");
    if (keepOne) {
      awards.removeWhere((item) {
        return _isAdded(item);
      });
    }
    mAwards.addAll(awards);
    _shortPriority();
    scheduleShowNext();
    if (awards.firstWhereOrNull((item) => (item.type == "furniture")) != null) {
      Future.delayed(const Duration(milliseconds: 500), () {
        Get.find<UserManager>().loadMyFurniture();
        MessageManager.syncStatusMessage(
            MessageManager.MESSAGE_FRESH_FURNITURE);
      });
    }
  }

  clearPop() {
    mAwards.clear();
  }

  resumeChange(bool resume) {
    _pageResume = resume;
    if (resume) {
      Future.delayed(const Duration(milliseconds: 600), () {
        scheduleShowNext();
      });
    }
  }

  bool _pageResume = false;

  Awards? _currentShowAward;
  bool forceDisable = false;

  forceInterrupt(bool forceDisable) {
    this.forceDisable = forceDisable;
    if (!forceDisable) {
      Future.delayed(const Duration(milliseconds: 600), () {
        scheduleShowNext();
      });
    }
  }

  scheduleShowNext({bool fromCycle = false}) {
    print("规划下一个弹窗:${_pageResume}  ${_currentShowAward} ${mAwards.length}");
    if (forceDisable) {
      return;
    }
    if (!_pageResume) {
      return;
    }
    if (_currentShowAward != null) {
      return;
    }
    final item = mAwards.firstOrNull;
    if (item == null) {
      _currentShowAward = null;
      return;
    }
    print("下一个弹窗:${item.type}");
    mAwards.remove(item);
    _currentShowAward = item;
    showAwardResult(item, fromPopList: true, (msg) {
      print("弹窗完毕:${item} ${_currentShowAward}");
      globalEvent().fire(AwardFinishEvent(item));
      _currentShowAward = null;
      scheduleShowNext(fromCycle: true);
    });
  }

  Future<void> loadFootStepsAndTales() async {
    if (userCenter.user?.inBind() == true) {
      return;
    }
    final resultTales = await Api.post((client) => client.newMikaTales());
    final resultFootSteps = await Api.post((client) => client.newFootsteps());
    final messageBean = await Api.post((client) => client.remindMessage());
    final festivalsBean = await Api.post((client) => client.listFestivals());

    globalStoreData.unreadFootstepNum.value =
        resultFootSteps?.items?.length ?? 0;
    globalStoreData.unreadTalesNum.value = resultTales?.items?.length ?? 0;

    ///清除掉不自动弹出的
    resultTales?.items?.removeWhere((item) => item.noAutoShow == true);
    resultFootSteps?.items?.removeWhere((item) => item.autoShow == true);

    if ((resultFootSteps?.items?.length ?? 0) >= 5 ||
        (resultTales?.items?.length ?? 0) >= 5) {
      final mikaNum = Get.find<UserManager>().user?.mika?.mika_no ?? "";
      final redCache = MySPUtil.getJson("read_tales_and_footstep_${mikaNum}");
      final redTales = redCache?["tales"] as List?;
      final redFootSteps = redCache?["footSteps"] as List?;
      if (redTales != null) {
        resultTales!.items
            ?.removeWhere((element) => redTales.contains(element.id));
      }
      if (redFootSteps != null) {
        resultFootSteps!.items
            ?.removeWhere((element) => redFootSteps.contains(element.id));
      }
    }

    if ((resultFootSteps?.items?.length ?? 0) >= 5 ||
        (resultTales?.items?.length ?? 0) >= 5) {
      final mikaNum = Get.find<UserManager>().user?.mika?.mika_no ?? "";
      final cache = {};
      cache["tales"] = resultTales?.items?.map((e) => e.id)?.toList();
      cache["footSteps"] = resultFootSteps?.items?.map((e) => e.id)?.toList();
      MySPUtil.setJson("read_tales_and_footstep_${mikaNum}", cache);

      ///触发时光机弹窗
      addAward(Awards("time_machine", priority: 10));
    } else {
      if (resultTales?.items?.isNotEmpty == true) {
        final award = resultTales?.items
            ?.map((item) => Awards("tale", tale: item, priority: 10));
        addAwards(award!.toList());
      }
      if (resultFootSteps?.items?.isNotEmpty == true) {
        final award = resultFootSteps?.items
            ?.map((item) => Awards("footstep", footstep: item, priority: 10));
        addAwards(award!.toList());
      }
    }

    if ((userCenter.user?.fullLevel ?? -1) >= 0) {
      if (messageBean != null && messageBean.items?.isNotEmpty == true) {
        addAward(Awards("message", otherData: messageBean, priority: 0));
      } else {
        addAward(Awards("greet", priority: 0));
      }
    }

    if (null != festivalsBean && festivalsBean.items?.isNotEmpty == true) {
      addAward(Awards("festival", otherData: festivalsBean, priority: 1));
    }
  }
}

showAwardResult(Awards item, Function(String? msg) finish,
    {bool fromPopList = false}) {
  switch (item.type) {
    case "fish":
    case "furniture":

      ///小鱼干弹窗 家具弹窗
      {
        showGainRewardsDialog(item, endAction: (msg) {
          finish(null);
        });
        break;
      }

    case "footstep":

      ///足迹弹窗
      {
        if (fromPopList) {
          ssReportSSEEvent("special_im", parameters: {
            "touch": "正常触发",
            "type": "成长足迹",
            "short": item.footstep!.name
          });
        }
        showGrowFootprintDialog(item.footstep!,
            content: "新的足迹", source: item.source, endAction: (msg) {
          finish(null);
        });
        break;
      }

    case "tale":

      ///四格漫画弹窗
      {
        if (fromPopList) {
          ssReportSSEEvent("special_im", parameters: {
            "touch": "正常触发",
            "type": "四格漫画",
            "short": item.tale!.name
          });
        }
        final mill = DateTime.now().millisecondsSinceEpoch;
        MySPUtil.set("comicKey", mill.toString());
        print("---${mill}");
        Get.toNamed(Routes.comic, arguments: item.tale)?.then((v) {
          finish(null);
        });
        break;
      }

    case "time_machine":
      {
        ///时光机弹窗
        Get.toNamed(Routes.timeMachineMain)?.then((v) {
          finish(null);
        });
        break;
      }
    case "level_up":
      {
        ///升级
        Get.toNamed(Routes.growUp)?.then((v) {
          finish(null);
        });
        break;
      }

    case "market_record":
      {
        ///好评弹窗
        AppConfig.isPositiveShow = true;
        ssReportSSEEvent("good_im");
        Get.dialog(const PopScope(child: PositiveReviewDialog()),
                useSafeArea: false,
                barrierDismissible: false,
                barrierColor: ColorUtil.color_dialog_bg,
                transitionDuration: const Duration(milliseconds: 300))
            .then((_) {
          finish(null);
        });
        break;
      }
    case "message":
      {
        ///消息提醒
        if (item.otherData is MessageBean) {
          final bean = item.otherData as MessageBean;
          if (bean.items.isNotEmpty) {
            globalStoreData.showRemindIndex.value = 0;
            showRemind(bean.items, finish);
          }
        }
        break;
      }

    case "greet":
      {
        ///问安
        var getGreetDateStr = "";
        getGreetDateStr = MySPUtil.get("greetDate") ?? "";
        if (getGreetDateStr == Jiffy.now().format(pattern: "yyyy-MM-dd")) {
          finish(null);
          return;
        }
        final List<String> btnStrs = [];
        List<Function> clicks = [];
        String content = "";
        int index = Random().nextInt(20);
        MySPUtil.set("greetDate", Jiffy.now().format(pattern: "yyyy-MM-dd"));
        var greetStr = "";
        switch (DateUtil.getTimePeriod()) {
          case "早上":
            greetStr = "早上";
            content =
                CopywritingConstant().messageInteractionMorningStrs[index];
            btnStrs.add(
                CopywritingConstant().messageInteractionMorningBtn1Strs[index]);
            btnStrs.add(
                CopywritingConstant().messageInteractionMorningBtn2Strs[index]);
            break;
          case "中午":
            greetStr = "中午";
            content = CopywritingConstant().messageInteractionNoonStrs[index];
            btnStrs.add(
                CopywritingConstant().messageInteractionNoonBtn1Strs[index]);
            btnStrs.add(
                CopywritingConstant().messageInteractionNoonBtn2Strs[index]);
            break;
          case "下午":
            greetStr = "下午";
            content =
                CopywritingConstant().messageInteractionAfternoonStrs[index];
            btnStrs.add(CopywritingConstant()
                .messageInteractionAfternoonBtn1Strs[index]);
            btnStrs.add(CopywritingConstant()
                .messageInteractionAfternoonBtn2Strs[index]);
            break;
          case "晚上":
            greetStr = "晚上";
            content =
                CopywritingConstant().messageInteractionEveningStrs[index];
            btnStrs.add(
                CopywritingConstant().messageInteractionEveningBtn1Strs[index]);
            btnStrs.add(
                CopywritingConstant().messageInteractionEveningBtn2Strs[index]);
            break;
        }
        btnStrs.forEach((item) {
          clicks.add((value, moodIndex) {
            switch (greetStr) {
              case "早上":
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "问安", "say_hello_type": "早上"});
                break;
              case "中午":
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "问安", "say_hello_type": "中午"});
                break;
              case "下午":
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "问安", "say_hello_type": "下午"});
                break;
              case "晚上":
                ssReportSSEEvent("remind_suc",
                    parameters: {"type": "问安", "say_hello_type": "晚上"});
                break;
            }
            Get.back();
          });
        });
        showGreetDialog(content, greetStr, btnStrs, clicks).then((_) {
          print("问安弹窗");
          finish(null);
        });
        break;
      }

    case "festival":
      {
        ///节日(满周、满月)
        if (item.otherData is MikaFestivalsBean) {
          final bean = item.otherData as MikaFestivalsBean;
          // 判断本地是否有节日
          final myFestivals = MySPUtil.get("myFestivals");

          if (null != myFestivals) {
            // 本地有节日
            final Map<String, dynamic> data = jsonDecode(myFestivals);
            final MikaFestivalsBean spBean = MikaFestivalsBean.fromJson(data);
            if (null != bean.items && bean.items!.isNotEmpty) {
              if (bean.items!.length > spBean.items!.length) {
                // 本地有节日，但是服务器有更新
                showFestivalDialog(bean, finish);
              } else {
                // 本地有节日，但是服务器无更新
                globalStoreData.festival.value = myFestivals;
                fireGlobalEvent(HomeFestivalRefreshEvent());
                finish(null);
              }
            }
          } else {
            if (null != bean.items && bean.items!.isNotEmpty) {
              // 本地没有节日
              showFestivalDialog(bean, finish);
            }
          }
        }
        break;
      }
  }
}

showRemind(List<MessageItem> messageList, Function(String? msg) finish) {
  final btnStrs = [
    messageList[globalStoreData.showRemindIndex.value].skipTitle ?? "",
    messageList[globalStoreData.showRemindIndex.value].goTitle ?? ""
  ];
  List<Function> clicks = [];
  btnStrs.forEach((item) {
    clicks.add((value, moodIndex) {
      if (value ==
          messageList[globalStoreData.showRemindIndex.value].skipTitle) {
        switch (messageList[globalStoreData.showRemindIndex.value].type) {
          case "anniversary": // 纪念日当天
          case "pre_anniversary": // 提前3天纪念日
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "纪念日", "choose": "不去"});
            break;
          case "diary": // 日记
            ssReportSSEEvent("remind_suc", parameters: {
              "type": "闺蜜日记",
              "mood_type":
                  messageList[globalStoreData.showRemindIndex.value].mood ?? "",
              "choose": "不去"
            });
            break;
          case "write_diary": // 写日记
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "间隔日记", "choose": "不去"});
            break;
          case "question": // Mika问答
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "mika问答间隔", "choose": "不去"});
            break;
          case "picture": // 相册
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "相册间隔", "choose": "不去"});
            break;
          case "tacit_question": // 你问我猜间隔
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你问我猜间隔", "choose": "不去"});
            break;
          case "tacit_perform": // 你演我猜间隔
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你演我猜间隔", "choose": "不去"});
            break;
          case "tacit_pic": // 你画我猜间隔
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你画我猜间隔", "choose": "不去"});
            break;
          case "create_tacit_question": // 创建了（出题）你问我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你问我猜出题", "choose": "不去"});
            break;
          case "create_tacit_pic_question": // 创建了（出题）你画我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你画我猜出题", "choose": "不去"});
            break;
          case "create_tacit_perform": // 创建了（出题）你演我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你演我猜出题", "choose": "不去"});
            break;
          case "answer_tacit_question": // 回答了你问我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你问我猜答题", "choose": "不去"});
          case "answer_tacit_perform": // 回答了你演我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你演我猜答题", "choose": "不去"});
            break;
          case "answer_tacit_pic_question": // 回答了你画我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你画我猜答题", "choose": "不去"});
            break;
        }
        Get.back();
      } else {
        switch (messageList[globalStoreData.showRemindIndex.value].type) {
          case "anniversary": // 纪念日当天
          case "pre_anniversary": // 提前3天纪念日
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "纪念日", "choose": "去"});
            // 跳转哔哔
            Get.toNamed(Routes.contact)?.then((value) {
              Get.back();
            });
            break;
          case "diary": // 日记
            ssReportSSEEvent("remind_suc", parameters: {
              "type": "闺蜜日记",
              "mood_type":
                  messageList[globalStoreData.showRemindIndex.value].mood ?? "",
              "choose": "去"
            });
            // 跳转日记详情
            final toDay =
                "${Jiffy.now().format(pattern: 'yyyy-MM-dd')} 00:00:00";
            Get.toNamed(Routes.detailsDiary,
                arguments: {"diaryDate": toDay, "source": "remind"});
            break;
          case "write_diary": // 写日记
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "间隔日记", "choose": "去"});
            // 跳转创建日记
            Get.toNamed(Routes.selectDiary,
                arguments: {"source": "remind", "moodIndex": moodIndex});
            break;
          case "question": // Mika问答
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "mika问答间隔", "choose": "去"});
            // 跳转mika问答一级页面
            Api.post((client) {
              return client.getListQuestions(1, 10);
            }).then((result) async {
              final questionsList = result?.questions ?? [];
              if (questionsList.isNotEmpty) {
                Get.toNamed(Routes.dayQaMainHave)?.then((value) {
                  Get.back();
                });
              } else {
                Get.toNamed(Routes.dayQaMainNot,
                    arguments: {"source": "remind"});
              }
            }).catchError((e) {
              if (e is RequestFailException) {
                MyToastUtil.showFormalToast(e.msg);
              } else {
                MyToastUtil.showFormalToast('网络请求出错辣~');
              }
            });
            break;
          case "picture": // 相册
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "相册间隔", "choose": "去"});
            // 跳转相册一级页面
            Get.toNamed(Routes.dripMain)?.then((value) {
              Get.back();
            });
            break;
          case "tacit_question": // 你问我猜间隔
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你问我猜间隔", "choose": "去"});
            // 跳转默契一级页面
            Get.toNamed(Routes.tacitPage, parameters: {"sourceIndex": "3"})
                ?.then((value) {
              Get.back();
            });
            break;
          case "tacit_perform": // 你演我猜间隔
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你演我猜间隔", "choose": "去"});
            // 跳转默契一级页面
            Get.toNamed(Routes.tacitPage, parameters: {"sourceIndex": "0"})
                ?.then((value) {
              Get.back();
            });
            break;
          case "tacit_pic": // 你画我猜间隔
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你画我猜间隔", "choose": "去"});
            // 跳转默契一级页面
            Get.toNamed(Routes.tacitPage, parameters: {"sourceIndex": "1"})
                ?.then((value) {
              Get.back();
            });
            break;

          case "create_tacit_audio": // 创建了（出题）你说我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你问说猜出题", "choose": "去"});
            // 跳转默契一级页面
            Get.toNamed(Routes.tacitPage, parameters: {"sourceIndex": "2"})
                ?.then((value) {
              Get.back();
            });

          case "create_tacit_question": // 创建了（出题）你问我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你问我猜出题", "choose": "去"});
            // 跳转默契一级页面
            Get.toNamed(Routes.tacitPage, parameters: {"sourceIndex": "3"})
                ?.then((value) {
              Get.back();
            });
            break;
          case "create_tacit_pic_question": // 创建了（出题）你画我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你画我猜出题", "choose": "去"});
            // 跳转默契一级页面
            Get.toNamed(Routes.tacitPage, parameters: {"sourceIndex": "1"})
                ?.then((value) {
              Get.back();
            });
            break;
          case "create_tacit_perform": // 创建了（出题）你演我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你演我猜出题", "choose": "去"});
            // 跳转默契一级页面
            Get.toNamed(Routes.tacitPage, parameters: {"sourceIndex": "0"})
                ?.then((value) {
              Get.back();
            });
            break;
          case "answer_tacit_question": // 回答了你问我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你问我猜答题", "choose": "去"});
            // 跳转你问我猜阅卷完成页
            Get.toNamed(Routes.qaComplete, parameters: {
              "id":
                  "${messageList[globalStoreData.showRemindIndex.value].dataId}"
            })?.then((value) {
              Get.back();
            });

          case "answer_tacit_perform": // 回答了你演我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你演我猜答题", "choose": "去"});
            final id =
                messageList[globalStoreData.showRemindIndex.value].dataId;
            if (id == null) {
              return;
            }
            Api.post((client) {
              return client.tacitPerformDetail(id);
            }).then((result) async {
              if (result != null) {
                if (result.status == 0) {
                  Get.toNamed(
                    Routes.actAndGuess,
                    arguments: result,
                  )?.then((value) {
                    Get.back();
                  });
                } else if (result.status == 1) {
                  Get.toNamed(Routes.actAndGuessDetailResult, arguments: id)
                      ?.then((value) {
                    Get.back();
                  });
                }
              }
            }).catchError((e) {
              if (e is RequestFailException) {
                MyToastUtil.showFormalToast(e.msg);
              } else {
                MyToastUtil.showFormalToast('网络请求出错辣~');
              }
            });
            break;

          case "answer_tacit_audio": // 回答了你说我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你说我猜答题", "choose": "去"});
            final id =
                messageList[globalStoreData.showRemindIndex.value].dataId;
            if (id == null) {
              return;
            }
            Get.toNamed(Routes.sayAndGuessDetailResult, arguments: id)
                ?.then((value) {
              Get.back();
            });
            break;

          case "answer_tacit_pic_question": // 回答了你画我猜
            ssReportSSEEvent("remind_suc",
                parameters: {"type": "你画我猜答题", "choose": "去"});
            // 跳转你画我猜阅卷完成页
            Get.toNamed(Routes.paintingCompletePage, parameters: {
              "id":
                  "${messageList[globalStoreData.showRemindIndex.value].dataId}"
            })?.then((value) {
              Get.back();
            });
            break;
        }
      }
    });
  });
  showGreetDialog(
          messageList[globalStoreData.showRemindIndex.value].content ?? "",
          messageList[globalStoreData.showRemindIndex.value].type ?? "",
          btnStrs,
          clicks)
      .then((_) {
    if (messageList.length > 1) {
      if (globalStoreData.showRemindIndex.value < messageList.length - 1) {
        globalStoreData.showRemindIndex.value++;
        showRemind(messageList, finish);
      } else {
        globalStoreData.showRemindIndex.value = 0;
        finish(null);
        Get.back();
      }
    } else {
      globalStoreData.showRemindIndex.value = 0;
      finish(null);
      Get.back();
    }
  });
}

/// 显示领取奖励弹窗
void showRewardDialog(List<Awards> awards, int showGainRewardsDialogNumber,
    bool isFirst, int length) {
  showGainRewardsDialog(awards[showGainRewardsDialogNumber], endAction: (msg) {
    if (!isFirst) {
      showGainRewardsDialogNumber += 1;
    }
    if (showGainRewardsDialogNumber != length) {
      showRewardDialog(
          awards, showGainRewardsDialogNumber, false, awards.length);
    }
  });
}

/// 触发对应节日弹窗
void showFestivalDialog(MikaFestivalsBean bean, Function(String? msg) finish) {
  String myFestivals = json.encode(bean);
  MySPUtil.set("myFestivals", myFestivals);
  globalStoreData.festival.value = myFestivals;
  fireGlobalEvent(HomeFestivalRefreshEvent());

  // 获取当前时间戳（毫秒）
  int currentTime = DateTime.now().millisecondsSinceEpoch;
  // 最小差值
  int minDifference = -1;
  // 最近的节日
  MikaFestivalItem? nearestItem;
  // 最近的节日下标
  int? nearestIndex;

  // 找出时间最近的节日
  for (int i = 0; i < bean.items!.length; i++) {
    var item = bean.items![i];
    if (item.time == null) continue;

    int diff = (item.time! - currentTime).abs();
    if (minDifference == -1 || diff < minDifference) {
      minDifference = diff;
      nearestItem = item;
      nearestIndex = i;
    }
  }

  // 找到最近节日后走对应的流程
  if (null != nearestItem) {
    showRealFestivalDialog(nearestItem, nearestItem.type!, finish);
  }
}

/// 触发对应节日弹窗
void showRealFestivalDialog(
    MikaFestivalItem bean, String type, Function(String? msg) finish) {
  switch (type) {
    case "week": // 满周
      print("最近节日弹窗-满周");
      /*showMikaFullWeekDialog(bean, () {
        // 取消弹窗(下次一定)
        finish(null);
      }, (isComplete) {
        if (isComplete) {
          print('完成满周关闭');
        } else {
          print('未完成满周关闭');
        }
        finish(null);
      });*/
      showMikaFullWeekDialog(bean).then((_) {
        finish(null);
      });
      break;
    case "month": // 满月
      print("最近节日弹窗-满月");
      /*showMikaFullMonthDialog(() {
        showMikaFullMonthRealDialog(bean, () {
          // 取消弹窗(下次一定)
          finish(null);
        }, (isComplete) {
          if (isComplete) {
            print('完成满月关闭');
          } else {
            print('未完成满月关闭');
          }
          finish(null);
        });
      });*/
      showMikaFullMonthDialog(() {
        showMikaFullMonthRealDialog(bean).then((_) {
          finish(null);
        });
      });
      break;
  }
}
