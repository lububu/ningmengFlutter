import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/core/extends/date_time.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/view/tacit/actAndGuess/act_detail_result_page/utils/act_and_guess_share_dialog.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../../app.dart';
import '../../../../bean/act_chat_list.dart';
import '../../../../net/api.dart';
import '../../../../user/user_center.dart';
import '../../../../utils/Analytics.dart';
import '../../../../utils/save_to_album.dart';
import '../../../../utils/share_util.dart';
import 'state.dart';

class ActDetailResultPageLogic extends GetxController {
  final ActDetailResultPageState state = ActDetailResultPageState();
  final userManager = Get.find<UserManager>();

  UserManager userCenter = Get.find<UserManager>();

  int time = DateTime.now().millisecondsSinceEpoch;
  bool _isLoading = false;
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.questionId.value = Get.arguments as int;

    ssReportSSEEvent("tacit_perform_im", parameters: {"page_name": "阅卷完成页"});
    scrollController.addListener(onScroll);
    requestWords();
    _loadSelfServiceMessage(time, showLoading: true).then((_) {
      _loadMessage(DateTime.now().millisecondsSinceEpoch);
    });
  }

  void _loadMessage(int sendTime) {
    IRCIMIWGetMessagesCallback callback = IRCIMIWGetMessagesCallback(
        onSuccess: (List<RCIMIWMessage>? t) async {
          if (t?.isNotEmpty != true) {
            return;
          }
          final haveItems = state.messages.value;
          if (haveItems.isEmpty) {
            state.messages.addAll(t!);
          }
          for (RCIMIWMessage item in t!) {
            final isAdd = (haveItems.firstWhereOrNull(
                    (it) => it.messageUId == item.messageUId)) !=
                null;
            if (isAdd) {
              continue;
            }
            state.messages.insert(0, item);
          }
          state.messages.refresh();
        },
        onError: (int? code) {});
    App.engine
        ?.getMessages(
            RCIMIWConversationType.group,
            state.questionId.value.toString(),
            null,
            sendTime,
            RCIMIWTimeOrder.before,
            RCIMIWMessageOperationPolicy.localRemote,
            20,
            callback: callback)
        .then((v) {
      print('获取历史消息1：${v}');
    });
  }

  onScroll() {
    if (!_isLoading &&
        !state.noHistoryForSelf.value &&
        (scrollController.position.maxScrollExtent -
                scrollController.position.pixels) <=
            50) {
      _isLoading = true;
      _loadSelfServiceMessage(time);
    }
  }

  @override
  onClose() {
    scrollController.dispose();
    super.onClose();
  }

  requestWords() async {
    var data = await Api.post(
        (client) => client.tacitPerformDetail(state.questionId.value));
    if (data == null) {
      MyToastUtil.showFormalToast("获取详情数据失败啦，请稍后再试");
      Get.back();
      return;
    }
    state.score.value = data!.score ?? 0;
    final actorCode = data!.userCode;

    ///出题方是自己
    if (actorCode == userManager.user?.code) {
      state.isActor.value = true;
      state.actorName.value = userManager.user?.name ?? "";
      state.guesserName.value = userManager.user?.other_user?.name ?? "";
    } else {
      state.isActor.value = false;
      state.actorName.value = userManager.user?.other_user?.name ?? "";
      state.guesserName.value = userManager.user?.name ?? "";
    }
    state.answer.value =
        data!.answers?.map((element) => element.answer ?? "").toList() ?? [];
    state.question.value = data!.question ?? "";
    if (data!.createTime != null) {
      final date = DateTime.parse(data!.createTime!);
      state.dataString.value = date.formatDateTime(partten: "yyyy.M.d");
    } else {
      state.dataString.value = "--";
    }
  }

  _reportShareClick(String type) {
    ssReportSSEEvent("share_ck",
        parameters: {"entrance": "你演我猜阅卷完成", "name": type});
  }

  shareActDetail() async {
    ///加载更多的数据
    if (state.noHistoryForSelf.value == false) {
      await _loadSelfServiceMessage(time, count: 70, showLoading: true);
    }
    showActAndGuessShareDialog(
        Get.context!,
        state.score.value,
        state.dataString.value,
        state.actorName.value,
        state.guesserName.value,
        state.question.value,
        state.answer.value,
        state.messages.value,
        state.isActor.value, (images) async {
      // 微信
      _reportShareClick("微信");
      final tempDir = await getTemporaryDirectory();
      final file = File(
          '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(images.first);
      ShareUtil.ShareImageToWx(file);
    }, (images) async {
      // 朋友圈
      _reportShareClick("朋友圈");
      final tempDir = await getTemporaryDirectory();
      final file = File(
          '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(images.first);
      ShareUtil.ShareImageToWxFriends(file);
    }, (images) async {
      // QQ
      _reportShareClick("qq");
      final tempDir = await getTemporaryDirectory();
      final file = File(
          '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(images.first);
      ShareUtil.ShareImageToQQ(file);
    }, (images) async {
      // 空间
      _reportShareClick("qq空间");
      final tempDir = await getTemporaryDirectory();
      final file = File(
          '${tempDir.path}/mika_share_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(images.first);
      ShareUtil.ShareImageToQZone(file);
    }, (images) async {
      // 本地
      _reportShareClick("保存");
      MyToastUtil.showFormalToast("保存成功辣~");
      for (var i = 0; i < images.length; i++) {
        SaveToAlbum.onSaveScreenshot(Get.context!, images[i]);
      }
    });
  }

  ///加载自己服务器的聊天数据
  Future<void> _loadSelfServiceMessage(int sendTime,
      {int count = 30, bool showLoading = false}) async {
    print("加载消息：${sendTime}  ${state.noHistoryForSelf.value} ");
    if (state.noHistoryForSelf.value) {
      _isLoading = false;
      return;
    }
    _isLoading = true;
    try {
      final list = await Api.post(
          (client) => client.tacitPerformChatDetail(
              state.questionId.value, sendTime, count),
          isShowDialog: showLoading);
      final items = await _transSelfItems(list?.items);
      final size = list?.items?.length ?? 0;
      print("加载消息：大小 ${size}");
      if (size < count) {
        state.noHistoryForSelf.value = true;
      }
      _isLoading = false;
      if (items?.isNotEmpty == true) {
        _calNeedShowTime(items!);
        state.messages.addAll(items!);
        time = items!.last.sentTime!;
      }
      _isLoading = false;
    } catch (e) {
      print(e);
      _isLoading = false;
    }
    return;
  }

  var firstShowTime1 = 0;
  var lastShowTime1 = 0;

  _resetShowTime() {
    firstShowTime1 = 0;
    lastShowTime1 = 0;
  }

  _intervalOffMinute(int time1, int time2) {
    return ((time1 / 60000).toInt() - (time2 / 60000).toInt());
  }

  _calNeedShowTime(List<RCIMIWMessage> messages, {bool append = true}) {
    ///接到消息列表尾部
    if (append) {
      if (lastShowTime1 == 0) {
        final first = messages.first;
        lastShowTime1 = first.sentTime ?? DateTime.now().millisecondsSinceEpoch;
      }
      var first = messages.first;
      for (var item in messages) {
        final time = item.sentTime;
        final preItem = first;
        first = item;
        if (time == null || item == preItem) {
          continue;
        }
        if (_intervalOffMinute(time, lastShowTime1).abs() < 2) {
          continue;
        }
        preItem.expansion ??= {};
        preItem.expansion!["needShowTime1"] = "true";
        lastShowTime1 = time;
        if (firstShowTime1 == 0) {
          firstShowTime1 =
              preItem.sentTime ?? DateTime.now().millisecondsSinceEpoch;
        }
      }
    } else {
      if (firstShowTime1 == 0) {
        final first = messages.first;
        firstShowTime1 =
            first.sentTime ?? DateTime.now().millisecondsSinceEpoch;
      }
      final reversMessage = messages.reversed.toList();
      for (var item in reversMessage) {
        final time = item.sentTime;
        if (time == null) {
          continue;
        }
        if (_intervalOffMinute(time, firstShowTime1).abs() < 2) {
          continue;
        }
        item.expansion ??= {};
        item.expansion!["needShowTime1"] = "true";
        firstShowTime1 = time;
      }
    }
  }

  _transSelfItems(List<Items>? items) async {
    if (items?.isNotEmpty != true) {
      return null;
    }
    var list = <RCIMIWMessage>[];
    final myCode = userCenter.user?.code ?? "";
    final allIds = state.messages.map((e) => e.messageUId);
    final okType = ["RC:HQVCMsg", "RC:TxtMsg", "RC:ImgMsg", "RC:IWNormalMsg"];
    for (var element in items!) {
      if (element.message_id != null && allIds.contains(element.message_id)) {
        continue;
      }
      if (!okType.contains(element.type)) {
        continue;
      }
      final message = await element.toRongMessage(
          state.questionId.value.toString(), myCode);
      if (message != null) {
        list.add(message);
      }
    }
    return list;
  }
}
