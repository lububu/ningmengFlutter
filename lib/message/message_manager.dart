import 'dart:convert';
import 'dart:math';

import 'package:get/get.dart';
import 'package:mika/bean/sign_contract_result.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/event/drip_event.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/view/main/main/logic.dart';
import 'package:mika/view/main/other/baby/logic.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../app.dart';
import '../core/utils/my_sp_util.dart';
import '../event/home_refresh_event.dart';
import '../event/message_event.dart';
import '../main.dart';
import '../route/Routes.dart';
import '../utils/task_utils.dart';
import '../view/fish_store/vipPage/twoPeoplePage/two_people_page_logic.dart';

//融云消息处理。
class MessageManager {
  //绑定与解绑消息，需要通知对方刷新用户信息
  static const MESSAGE_BIND_SUCCESS = "bind_success";
  static const MESSAGE_RECOVER_SUCCESS = "recover_success";

  //刷新相册详情
  static const MESSAGE_FRESH_ALBUM_DETAIL = "fresh_album_detail";

  //刷新相册
  static const MESSAGE_FRESH_ALBUM = "fresh_album";

  //用户数据改变
  static const MESSAGE_USER_INFO_CHANGE = "user_info_chang";

  //签约改变
  static const MESSAGE_SIGN_CHANGE = "fresh_sign_change";

  //对方砸蛋数量改变
  static const MESSAGE_CLICK_EGG = "fresh_click_egg_count";

  //对方拼图改变
  static const MESSAGE_FRESH_JAGSAW = "fresh_fresh_jagsaw";

  //对方进入App首页
  static const MESSAGE_ONLINE_FRESH = "message_online_fresh";
  static const MESSAGE_ONLINE_CONFIRM = "message_online_confirm";

  //小鱼干界面刷新
  static const MESSAGE_FRESH_FISH_STORE = "message_fresh_fish_store";
  //钻石界面刷新
  static const MESSAGE_FRESH_STONE_STORE = "message_fresh_stone_store";


  //发送消息，需要通知对方刷新红点信息
  static const MESSAGE_RED_MESSAGE = "message_red_message";

  //你问我猜答题成功，需要通知对方
  static const MESSAGE_COMPLETE_QA = "message_complete_qa";

  //你问我猜出题成功，需要通知对方
  static const MESSAGE_SET_QA = "message_complete_qa";

  //你画我猜答题成功，需要通知对方
  static const MESSAGE_DRAW_ANSWER = "message_draw_answer";

  //你画我猜出题成功，需要通知对方
  static const MESSAGE_DRAW_SET = "message_draw_set";

  //你演我猜答题成功，需要通知对方
  static const MESSAGE_ACT_AND_GUESS_ANSWER = "message_act_and_guess_answer";

  //你演我猜出题成功，需要通知对方
  static const MESSAGE_ACT_AND_GUESS_SET = "message_act_and_guess_set";

  //你说我猜答题成功，需要通知对方
  static const MESSAGE_SAY_AND_GUESS_ANSWER = "message_say_and_guess_answer";

  //你说我猜出题成功，需要通知对方
  static const MESSAGE_SAY_AND_GUESS_SET = "message_say_and_guess_set";

  //发送消息，通知装修改变
  static const MESSAGE_FRESH_DECORATION = "message_fresh_decoration";

  //发送消息，通知家具改变
  static const MESSAGE_FRESH_FURNITURE = "message_fresh_furniture";

  //发送消息，通知对方日记改变
  static const MESSAGE_DIARY_FRESH = "message_diary_fresh";

  //发送消息，通知对方回答了今日问答
  static const MESSAGE_FRESH_DAT_ANSWER = "message_fresh_dat_answer";

  //发送消息，通知对方领取了今日问答
  static const MESSAGE_FRESH_DAT_RECEIVE = "message_fresh_dat_receive";

  //发送消息，通知对方回答了今日问答（都回答了）
  static const MESSAGE_FRESH_DAT_ANSWER_ALL = "message_fresh_dat_answer_all";

  //发送消息，通知对方领取了今日问答(首次)
  static const MESSAGE_FRESH_DAT_FIRST_RECEIVE =
      "message_fresh_dat_first_receive";

  //刷新yoko
  static const MESSAGE_FRESH_YOKE = "flush_yoke";

  //刷新小鱼干数量
  static const MESSAGE_FRESH_FISH_COUNT = "message_fresh_fish_count";
  //刷新钻石数量
  static const MESSAGE_FRESH_STONE_COUNT = "message_fresh_stone_count";

  //刷新纪念日
  static const MESSAGE_FRESH_COMMEMORATE = "message_fresh_commeorate";

  //升级
  static const MESSAGE_AWARDS = "awards";

  //告诉对方我是否在你演我猜界面
  static const MESSAGE_NOTIFY_IN_ACT_AND_GUESS_PAGE =
      "message_notify_in_act_and_guess_page";
  static const MESSAGE_NOTIFY_IN_ACT_AND_GUESS_PAGE_CALLBACK =
      "message_notify_in_act_and_guess_page_callback";

  static const MESSAGE_NOTIFY_IN_SAY_AND_GUESS_PAGE =
      "message_notify_in_say_and_guess_page";
  static const MESSAGE_NOTIFY_IN_SAY_AND_GUESS_PAGE_CALLBACK =
      "message_notify_in_say_and_guess_page_callback";

  //修改爱称和Mika昵称，需要通知对方
  static const MESSAGE_MODIFY_NICK_NAME = "message_modify_nick_name";

  //保存头像成功，需要通知对方
  static const MESSAGE_SAVE_HEAD_SUCCESS = "message_save_head_success";

  //购买双人月卡成功，需要通知对方
  static const MESSAGE_PAY_DOUBLE_VIP = "message_pay_double_vip";

  static var messageListener = <String, Function(RCIMIWMessage? message)>{};

  static addMessageListener(RCIMIWConversationType type, String targetId,
      Function(RCIMIWMessage? message) callback) {
    final key = "${type.name}_${targetId}";
    messageListener[key] = callback;
  }

  static removeMessageListener(
    RCIMIWConversationType type,
    String targetId,
  ) {
    final key = "${type.name}_${targetId}";
    messageListener.remove(key);
  }

  static var rongyunMessageHandler = (RCIMIWMessage? message, int? left,
      bool? offline, bool? hasPackage) async {
    print("融云消息处理:${jsonEncode(message)}  ${left}");
    if (message == null) {
      return;
    }
    final key = "${message.conversationType?.name}_${message.targetId}";
    messageListener[key]?.call(message);
    if (message.conversationType == RCIMIWConversationType.system) {
      print("系统消息:${message.toString()}");
      return;
    }
    if (message.conversationType == RCIMIWConversationType.private &&
        message.targetId != "admin") {
      App.engine?.getUnreadCount(
          RCIMIWConversationType.private, message!.targetId ?? "", null,
          callback: IRCIMIWGetUnreadCountCallback(
              onSuccess: (int? count) {
                globalStoreData.redPoint.unReadChatCount.value =
                    min((count ?? 0), 99);
              },
              onError: (int? code) {}));
    }
    if (message.conversationType == RCIMIWConversationType.group) {
      App.engine?.getUnreadCount(
          RCIMIWConversationType.group, message!.targetId ?? "", null,
          callback: IRCIMIWGetUnreadCountCallback(
              onSuccess: (int? count) {
                globalStoreData.performUnreadNum.value = count ?? 0;
              },
              onError: (int? code) {}));
    }

    ///哔哔消息
    if ((message is! RCIMIWCustomMessage ||
            message.policy == RCIMIWCustomMessagePolicy.normal) &&
        (message.conversationType == RCIMIWConversationType.private)) {
      App.eventBus.fire(FreshEvent(message));
    }

    ///你演我猜、你说我猜群聊消息
    if ((message is! RCIMIWCustomMessage ||
            message.policy == RCIMIWCustomMessagePolicy.normal) &&
        (message.conversationType == RCIMIWConversationType.group)) {
      App.eventBus.fire(FreshEvent(message));
    }
    //状态通知消息
    if (message is RCIMIWCustomMessage &&
        message.policy == RCIMIWCustomMessagePolicy.status) {
      switch (message.identifier) {
        case MESSAGE_USER_INFO_CHANGE:
          final user = await Get.find<UserManager>().updateUserinfo();
          break;
        case MESSAGE_RECOVER_SUCCESS:
          //绑定与解绑,用户改变，这儿需要刷新用户信息
          final um = Get.find<UserManager>();
          final user = await um.syncAllData(updateUserInfo: true);
          //返回首页
          Get.until((a) {
            return a.settings?.name == Routes.home;
          });
          break;
        case MESSAGE_BIND_SUCCESS:
          //绑定与解绑,用户改变，这儿需要刷新用户信息
          final um = Get.find<UserManager>();
          final user = await um.syncAllData(updateUserInfo: true);
          if (MESSAGE_BIND_SUCCESS == message.identifier) {
            globalStoreData.toDayTaskList.clear();
            MySPUtil.remove("myFestivals");
            globalStoreData.festival.value = '';

            if (um.user?.other_user != null) {
              Future.delayed(const Duration(milliseconds: 500), () {
                Get.offNamedUntil(
                    Routes.homeMatch, (a) => (a.settings.name == Routes.home));
              });
            } else {
              //返回首页
              Get.until((a) {
                return a.settings?.name == Routes.home;
              });
              Get.find<MainPageLogic>().checkBreakOff();
            }
          }
          break;
        case MESSAGE_FRESH_ALBUM_DETAIL:
          //刷新相册详情消息
          fireGlobalEvent(DripEvent("change_success"));
          break;
        case MESSAGE_FRESH_ALBUM:
          //刷新相册详情消息
          fireGlobalEvent(DripEvent("change_success"));
          break;
        case MESSAGE_FRESH_YOKE:
          //刷新yoke
          final extra = message.extra;
          if (extra?.isNotEmpty == true) {
            final map = jsonDecode(extra!) as Map<String, dynamic>;
            final yoke = map["yoke"];
            if (yoke is int) {
              Get.find<UserManager>().modifyUserInfo(yoke: yoke);
            }
          }
          break;
        case MESSAGE_SIGN_CHANGE:
          //刷新签约
          print("收到签约信息改变消息");
          fireGlobalEvent(SignChangeEvent());
          break;
        case MESSAGE_CLICK_EGG:
          print("是否在破壳界面");
          //刷新破壳
          await Get.find<UserManager>().loadOtherExtraData();
          fireGlobalEvent(ClickEggChangeEvent());
          break;
        case MESSAGE_FRESH_JAGSAW:
          //刷新拼图
          await Get.find<UserManager>().loadOtherExtraData();
          break;
        case MESSAGE_FRESH_FISH_STORE:
          //小鱼干界面刷新
          Get.find<UserManager>().loadFishCount();
          globalEvent().fire(FreshFishStoreEvent());
          break;
        case MESSAGE_FRESH_STONE_STORE:
          //钻石界面刷新
          globalEvent().fire(FreshStoneStoreEvent());
          break;
        case MESSAGE_RED_MESSAGE:
          Get.find<UserManager>().loadRedPointData();
          break;
        case MESSAGE_FRESH_DECORATION:
          globalEvent().fire(FreshDecorationEvent());
          break;
        case MESSAGE_COMPLETE_QA:
          App.eventBus.fire(QuestionPageRefreshEvent());
          App.eventBus.fire(RefreshTacitEvent());
          break;
        case MESSAGE_SET_QA:
          App.eventBus.fire(QuestionPageRefreshEvent());
          App.eventBus.fire(RefreshTacitEvent());
          break;
        case MESSAGE_DRAW_ANSWER:
          App.eventBus.fire(PaintingPageRefreshEvent());
          App.eventBus.fire(RefreshTacitEvent());
          break;
        case MESSAGE_DRAW_SET:
          App.eventBus.fire(PaintingPageRefreshEvent());
          App.eventBus.fire(RefreshTacitEvent());
          break;
        case MESSAGE_ACT_AND_GUESS_SET:
          App.eventBus.fire(PerformancePageRefreshEvent());
          App.eventBus.fire(RefreshTacitEvent());
          break;
        case MESSAGE_SAY_AND_GUESS_SET:
          App.eventBus.fire(SpeakPageRefreshEvent());
          App.eventBus.fire(RefreshTacitEvent());
          break;
        case MESSAGE_ACT_AND_GUESS_ANSWER:
          App.eventBus.fire(PerformancePageRefreshEvent());
          App.eventBus.fire(RefreshTacitEvent());
          final extraString = message.fields?["correct"]?.toString() == "true";
          globalEvent().fire(ActAndGuessFinishEvent(extraString));
          break;
        case MESSAGE_SAY_AND_GUESS_ANSWER:
          App.eventBus.fire(SpeakPageRefreshEvent());
          App.eventBus.fire(RefreshTacitEvent());
          final extraString = message.fields?["correct"]?.toString() == "true";
          globalEvent().fire(SayAndGuessFinishEvent(extraString));
          break;
        case MESSAGE_FRESH_FURNITURE:
          final um = Get.find<UserManager>();
          um.loadMyFurniture();
          um.loadFishCount();
          break;
        case MESSAGE_DIARY_FRESH:
          App.eventBus.fire(HomeRefreshEvent());
          App.eventBus.fire(RefreshDiaryEvent());
          App.eventBus.fire(DetalesDiaryEvent());
          break;
        case MESSAGE_ONLINE_FRESH:
        case MESSAGE_ONLINE_CONFIRM:
          if (message.identifier == MESSAGE_ONLINE_FRESH) {
            MessageManager.syncStatusMessage(
                MessageManager.MESSAGE_ONLINE_CONFIRM);
          }
          finishTask("both_online");
          reportEvent("bothOnline");
          break;
        case MESSAGE_FRESH_DAT_ANSWER:
          App.eventBus.fire(DayQaRefreshAnswerEvent());
          break;
        case MESSAGE_FRESH_DAT_RECEIVE:
          Get.find<UserManager>().loadRedPointData();
          App.eventBus.fire(DayQaGetRefreshEvent());
          break;
        case MESSAGE_FRESH_DAT_ANSWER_ALL:
          App.eventBus.fire(DayQaGetAllRefreshEvent());
          break;
        case MESSAGE_FRESH_DAT_FIRST_RECEIVE:
          Get.find<UserManager>().loadRedPointData();
          App.eventBus.fire(DayQaGetRefreshFirstEvent());
          break;
        case MESSAGE_FRESH_COMMEMORATE: //刷新纪念日
          App.eventBus.fire(CommemorateRefreshEvent());
          break;
        case MESSAGE_AWARDS:

          ///升级奖励
          final extraString = message.extra;
          if (extraString?.isNotEmpty == true) {
            final extra = jsonDecode(extraString!);
            final source = extra["source"];
            final map = extra as Map<String, dynamic>?;
            final awards = map?["awards"];
            final list = (awards as List<dynamic>?)?.map((e) {
              final award = Awards.fromJson(e as Map<String, dynamic>);
              award.source = source;
              return award;
            }).toList();

            print("奖励消息1");
            if (list != null) {
              if ("sign" == source) {
                ///签约成功奖励
                await Future.delayed(const Duration(seconds: 2));
                Get.until((page) => page.settings.name == Routes.home);
              } else if ("hatch" == source) {
                Get.find<UserManager>().updateUserinfo();

                ///破蛋成功奖励
                Get.until((page) => page.settings.name == Routes.home);
              } else if ("start_level" == source) {
                ///孵化成功奖励
                Get.until((page) => page.settings.name == Routes.home);
                await Get.find<UserManager>().updateUserinfo();
                Get.find<MainPageLogic>().requestInteraction("消息");
              } else if ("level_up" == source) {
                ///升级成功奖励
                await Future.delayed(const Duration(milliseconds: 1500));
                Get.until((page) => page.settings.name == Routes.home);
                Get.find<UserManager>().updateUserinfo();
              }
              list.forEach((item) => item.priority = 6);
              Get.find<MainPageLogic>().popHandler.addAwards(list);
            }
          }
          break;
        case MESSAGE_FRESH_FISH_COUNT:
          final extra = message.fields;
          if (extra!= null && extra.isNotEmpty == true) {
            final fishCount = extra["fishCount"];
            if (fishCount != null) {
              Get.find<UserManager>().modifyFish(int.parse(fishCount));
            }else{
              Get.find<UserManager>().loadFishCount();
            }
          } else {
            Get.find<UserManager>().loadFishCount();
          }
          break;
        case MESSAGE_FRESH_STONE_COUNT:
          final extra = message.fields;
          if (extra?.isNotEmpty == true) {
            final stoneCount = extra!["stoneCount"];
            if (stoneCount!=null) {
              Get.find<UserManager>().modifyStone(int.parse(stoneCount));
            }else{
              Get.find<UserManager>().loadFishCount();
            }
          } else {
            Get.find<UserManager>().loadFishCount();
          }
          break;
        case MESSAGE_NOTIFY_IN_ACT_AND_GUESS_PAGE:
          globalEvent().fire(OtherInActAndGuessPage());
          final extraString =
              message.fields?["inActPage"]?.toString() == "true";
          globalStoreData.otherIsOnLine.value = extraString;
          break;
        case MESSAGE_NOTIFY_IN_ACT_AND_GUESS_PAGE_CALLBACK:
          globalStoreData.otherIsOnLine.value = true;
          break;

        case MESSAGE_NOTIFY_IN_SAY_AND_GUESS_PAGE:
          globalEvent().fire(OtherInSayAndGuessPage());
          final extraString =
              message.fields?["inActPage"]?.toString() == "true";
          globalStoreData.otherIsOnSayAndGuess.value = extraString;
          break;
        case MESSAGE_NOTIFY_IN_SAY_AND_GUESS_PAGE_CALLBACK:
          globalStoreData.otherIsOnSayAndGuess.value = true;
          break;

        case MESSAGE_MODIFY_NICK_NAME:
          Get.find<UserManager>().doHttpGetListUserMika();
          Get.find<UserManager>().updateUserinfo();
          break;
        case MESSAGE_SAVE_HEAD_SUCCESS:
          Get.find<UserManager>().updateUserinfo();
          break;
        case MESSAGE_PAY_DOUBLE_VIP:
          Get.find<TwoPeoplePageLogic>().doHttpListVipGoods();
          break;
        default:
          break;
      }
    }
  };

  static var rongyunMessageBlocked = (RCIMIWBlockedMessageInfo? info) {
    final engin = App.engine;
    if (engin == null) {
      return;
    }
    final messageUid = info?.blockedMsgUId;
    if (messageUid?.isNotEmpty != true) {
      return;
    }
    engin.getMessageByUId(messageUid!,
        callback: IRCIMIWGetMessageCallback(
            onSuccess: (message) async {
              if (message != null) {
                final code = await engin.deleteMessages(
                    RCIMIWConversationType.private,
                    message?.targetId ?? "",
                    null,
                    [message]);
                if (code == 0) {
                  MyToastUtil.showFormalToast("消息包含非法内容");
                  await Future.delayed(const Duration(seconds: 1));
                  fireGlobalEvent(FreshEvent(message, action: 1));
                }
              }
            },
            onError: (code) {}));
  };

  static var onPrivateReadReceived = (
    String? targetId,
    String? channelId,
    int? timestamp,
  ) async {
    print("消息已读回调111111");
    globalEvent().fire(MessageReadChangeEvent(
        targetId: targetId, channelId: channelId, timestamp: timestamp));
  };

  static var onGroupReadReceived = (
    String? targetId,
    String? messageUId,
    Map? respondUserIds,
  ) async {
    print("群消息已读回调:onGroupMessageReadReceiptResponseReceived");
    try {
      globalEvent().fire(GroupMessageReadChangeEvent(
          targetId: targetId,
          messageUId: messageUId,
          respondUserIds: respondUserIds));
    } catch (e) {
      print(e);
    }
  };

  static var onGroupReadReceived1 = (
    String? targetId,
    String? messageUId,
  ) async {
    print("群消息已读回调:onGroupMessageReadReceiptRequestReceived");
  };

  /// 同步状态信号发送
  /// status 状态信号码
  ///  extData 额外的数据传递
  static syncStatusMessage(String status,
      {String? targetCode, Map<String, dynamic>? extData}) async {
    final otherCode =
        targetCode ?? Get.find<UserManager>().user?.other_user?.code;
    if (otherCode?.isNotEmpty != true) {
      return;
    }
    final extraData = extData ?? {};
    extraData["key"] = status;
    print("同步消息发送2222");
    RCIMIWCustomMessage? message = await App.engine?.createCustomMessage(
        RCIMIWConversationType.private,
        otherCode!,
        null,
        RCIMIWCustomMessagePolicy.status,
        status,
        extraData);
    if (message == null) {
      return;
    }
    print("同步消息发送0:${message}");
    final code = await App.engine?.sendMessage(message,
        callback: RCIMIWSendMessageCallback(onMessageSaved: (message) {
          print("同步消息发送1:${message}");
        }, onMessageSent: (
          code,
          message,
        ) {
          print("同步消息发送2:${code} ${message}");
        }));
    print("发送状态更新消息：${code}");
  }
}
