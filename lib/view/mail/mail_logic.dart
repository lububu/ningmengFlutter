import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/copywriting.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';

import '../../bean/interaction_message_bean.dart';
import '../../bean/sign_contract_result.dart';
import '../../constant/ColorUtil.dart';
import '../../core/utils/my_toast_util.dart';
import '../../dialog/gain_rewards_dialog.dart';
import '../../dialog/public_dialog.dart';
import '../../main.dart';
import '../../net/api.dart';
import '../../route/Routes.dart';
import 'mail_state.dart';

class MailLogic extends GetxController {
  final MailState state = MailState();
  final userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    _randomStr();
    doHttpGetInteractionMessage();
    doHttpGetOfficialDot();
    doHttpGetGiftMessage();
  }

  @override
  void onReady() {
    super.onReady();
    showPublicNetWorkProgressDialog();

    once(
      state.isDataReady,
      (_) {
        /*if (state.interactionMessageList.value.isNotEmpty &&
            state.isNotRead.value == true) {
          state.pageController.jumpToPage(0);
          state.tabIndex.value = 0;
        } else if (state.interactionMessageList.value.isEmpty &&
            state.isNotRead.value == true) {
          state.pageController.jumpToPage(1);
          state.tabIndex.value = 1;
        } else {
          state.pageController.jumpToPage(0);
          state.tabIndex.value = 0;
        }*/
        if(globalStoreData.redPoint.hasNewMail.value && globalStoreData.redPoint.hasNewLetter.value){
          state.pageController.jumpToPage(1);
          state.tabIndex.value = 1;
        }else if(!globalStoreData.redPoint.hasNewMail.value && !globalStoreData.redPoint.hasNewLetter.value){
          state.pageController.jumpToPage(1);
          state.tabIndex.value = 1;
        }else if(globalStoreData.redPoint.hasNewMail.value && !globalStoreData.redPoint.hasNewLetter.value){
            state.pageController.jumpToPage(0);
            state.tabIndex.value = 0;
        }else if(!globalStoreData.redPoint.hasNewMail.value && globalStoreData.redPoint.hasNewLetter.value){
          state.pageController.jumpToPage(1);
          state.tabIndex.value = 1;
        }
        ssReportSSEEvent("letter_im", parameters: {
          "up_name": state.tabIndex.value == 0
              ? "互动"
              : state.tabIndex.value == 1
                  ? "官方"
                  : ""
        });
        if (Get.isDialogOpen == true &&
            Get.rawRoute?.settings.name == 'PublicNetWorkProgressDialog') {
          Get.back();
        }
      },
    );
  }

  void _updateDataReady() {
    if (state.isInteractionHttp.value && state.isOfficialHttp.value && state.isGiftlHttp.value) {
      state.isDataReady.value = true;
    }
  }

  /// 随机底部提示
  _randomStr() {
    int index = state.random.nextInt(3);
    state.bomTip.value = CopywritingConstant().mailStrs[index];
  }

  /// 获取互动消息列表
  doHttpGetInteractionMessage() {
    Api.post((client) {
      return client.pageMessages(state.page.value, state.size.value);
    }).then((result) async {
      if (state.isRefreshing.value || state.page.value == 1) {
        state.interactionMessageList.value = result?.items ?? [];
      } else {
        if (result!.items!.isNotEmpty) {
          final listState = state.animatedListKey.currentState;
          final newItems = result.items!;
          final startIndex = state.interactionMessageList.length;
          state.interactionMessageList.value.addAll(result.items!);
          // 为每个新项触发插入
          for (int i = 0; i < newItems.length; i++) {
            listState?.insertItem(
              startIndex + i,
              duration: state.insertAnimationDuration,
            );
          }
          state.easyRefreshController.finishLoad();
        } else {
          state.easyRefreshController.finishLoad(IndicatorResult.success);
        }
      }
      state.isInteractionHttp.value = true;
      _updateDataReady();
      state.interactionMessageList.refresh();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 获取官方消息列表
  doHttpGetOfficialMessage() {
    Api.post((client) {
      return client.listLetters();
    }).then((result) async {
      final msgList = result?.items ?? [];
      final userLetterIds = result?.userLetterIds ?? [];
      final msgIdList = [];

      msgList.forEach((msg) {
        msgIdList.add(msg.id);
      });

      // 顶部小红点
      if (userLetterIds.length < msgIdList.length) {
        state.isNotRead.value = true;
      } else {
        state.isNotRead.value = false;
      }

      // item小红点
      for (var item in msgList) {
        if (userLetterIds.contains(item.id)) {
          item.isNotRead = false;
        } else {
          item.isNotRead = true;
        }
      }
      state.officialMessageList.value = msgList;
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 获取礼物消息列表
  doHttpGetGiftMessage() {
    Api.post((client) {
      return client.pagePackMessages(state.giftPage.value, state.giftSize.value);
    }).then((result) async {
      if (state.giftPage.value == 1) {
        state.giftMessageList.value = result?.items ?? [];
      } else {
        if (result != null && result.items != null && result.items!.isNotEmpty) {
          state.giftMessageList.addAll(result.items!);
          state.easyGiftRefreshController.finishLoad(IndicatorResult.success);
        } else {
          state.easyGiftRefreshController.finishLoad(IndicatorResult.success);
        }
      }
      state.isGiftlHttp.value = true;
      _updateDataReady();
      state.giftMessageList.refresh();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 获取官方消息-小红点
  doHttpGetOfficialDot() {
    Api.post((client) {
      return client.listLetters();
    }).then((result) async {
      final msgList = result?.items ?? [];
      final userLetterIds = result?.userLetterIds ?? [];
      final msgIdList = [];

      msgList.forEach((msg) {
        msgIdList.add(msg.id);
      });

      // 顶部小红点
      if (userLetterIds.length < msgIdList.length) {
        state.isNotRead.value = true;
      } else {
        state.isNotRead.value = false;
      }

      state.isOfficialHttp.value = true;
      _updateDataReady();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 下拉刷新（互动消息）
  onRefresh() async {
    // 标记刷新状态
    state.isRefreshing.value = true;
    // 重置列表key
    state.animatedListKey = GlobalKey<AnimatedListState>();
    // 重置分页
    state.page.value = 1;
    // 获取新数据
    await doHttpGetInteractionMessage();
    // 完成刷新
    state.easyRefreshController.finishRefresh();
    // 重置刷新状态
    state.isRefreshing.value = false;
  }

  /// 上拉加载（互动消息）
  onLoad() async {
    state.page.value = state.page.value += 1;
    await doHttpGetInteractionMessage();
  }

  /// 下拉刷新（礼物消息）
  onGiftRefresh() async {
    // 重置分页
    state.giftPage.value = 1;
    // 获取新数据
    await doHttpGetGiftMessage();
    // 完成刷新
    state.easyGiftRefreshController.finishRefresh();
  }

  /// 上拉加载（礼物消息）
  onGiftLoad() async {
    state.giftPage.value = state.giftPage.value += 1;
    await doHttpGetGiftMessage();
  }

  /// 切换tab
  void onCheckTab(int index) async {
    if (index == 0) {
      state.pageController.page == 0;
      state.page.value = state.page.value = 1;
      await doHttpGetInteractionMessage();
    } else if(index == 1){
      doHttpGetOfficialMessage();
    } {
      doHttpGetGiftMessage();
    }
  }

  /// 阅读信件-官方
  doHttpReadLetter(int index) {
    if (state.officialMessageList.value[index].isNotRead == true) {
      Api.post((client) {
        return client.readLetter(state.officialMessageList.value[index].id!);
      }).then((result) async {
        switch (state.officialMessageList[index].type) {
        case "amway":
          Get.toNamed(Routes.marketingMain)?.then((value) {
            showGainRewardsDialog(result!.awards![0], endAction: (msg) {
              onCheckTab(1);
              final awards = result!.awards![0];
              if (awards.type == "furniture") {
                Get.find<UserManager>().loadMyFurniture();
                MessageManager.syncStatusMessage(
                    MessageManager.MESSAGE_FRESH_FURNITURE);
              }
            });
          });
          break;
          case "text":
            Get.toNamed(Routes.mailDetails, parameters: {
              "content": state.officialMessageList.value[index].content ?? "",
              "date": state.officialMessageList.value[index].createTime ?? "",
            })?.then((value) {
              showGainRewardsDialog(result!.awards![0], endAction: (msg) {
                onCheckTab(1);

                final awards = result!.awards![0];
                if (awards.type == "furniture") {
                  Get.find<UserManager>().loadMyFurniture();
                  MessageManager.syncStatusMessage(
                      MessageManager.MESSAGE_FRESH_FURNITURE);
                }
              });
            });
            break;
          case "html":
            Get.toNamed(Routes.webview, parameters: {
              "url": state.officialMessageList[index].content ?? '',
              "title": state.officialMessageList[index].name ?? '',
            })?.then((value) {
              final awards = result!.awards![0];
              showGainRewardsDialog(awards, endAction: (msg) {
                onCheckTab(1);

                final awards = result!.awards![0];
                if (awards.type == "furniture") {
                  Get.find<UserManager>().loadMyFurniture();
                  MessageManager.syncStatusMessage(
                      MessageManager.MESSAGE_FRESH_FURNITURE);
                }
              });
            });
            break;
        }
      }).catchError((e) {
        if (e is RequestFailException) {
          MyToastUtil.showFormalToast(e.msg);
        } else {
          MyToastUtil.showFormalToast('网络请求出错辣~');
        }
      });
    } else {
      switch (state.officialMessageList[index].type) {
        case "amway":
          Get.toNamed(Routes.marketingMain);
          break;
        case "text":
          Get.toNamed(Routes.mailDetails, parameters: {
            "content": state.officialMessageList.value[index].content ?? "",
            "date": state.officialMessageList.value[index].createTime ?? "",
          });
          break;
        case "html":
          Get.toNamed(Routes.webview, parameters: {
            "url": state.officialMessageList[index].content ?? '',
            "title": state.officialMessageList[index].name ?? '',
          });
          break;
      }
    }
  }

  /// 清除所有互动消息
  doHttpClearInteractionMessage() {
    Api.post((client) {
      return client.hideAllMessage();
    }).then((result) async {
      onRefresh();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 阅读信件-互动
  doHttpReadInteraction(int index) {
    Api.post((client) {
      return client.hideMessage(
          state.interactionMessageList.value[index].id!.toString());
    }).then((result) async {
      switch (state.interactionMessageList.value[index].type) {
        case "diary": // 日记
          // 跳转日记详情
          final item = '${state.interactionMessageList.value[index].createTime?.substring(0,10)} 00:00:00';
          Get.toNamed(Routes.detailsDiary,arguments: {
            "diaryDate": item
          })?.then((value) {
            // onRefresh();
            removeInteractionMessage(index);
          });
          break;
        case "comment_diary": // 评论了日记
          final item = '${state.interactionMessageList.value[index].createTime?.substring(0,10)} 00:00:00';
          // 跳转日记详情，定位到该评论位置
          Get.toNamed(Routes.detailsDiary,arguments: {
            "diaryDate": item
          })?.then((value) {
            // onRefresh();
            removeInteractionMessage(index);
          });
          break;
        case "picture": // 相册
          // 跳转相册一级页面
          Get.toNamed(Routes.dripMain)?.then((value) {
            // onRefresh();
            removeInteractionMessage(index);
          });
          break;
        case "anniversary" || "pre_anniversary": // 纪念日当天、提前三天提醒纪念日
          // 跳转纪念日一级页面
          Get.toNamed(Routes.commemorate)?.then((value) {
            // onRefresh();
            removeInteractionMessage(index);
          });
          break;
        case "answer_tacit_question": // 回答了你问我猜
          // 跳转该你问我猜的阅卷完成页
          Get.toNamed(Routes.qaComplete, parameters: {
            "id": "${state.interactionMessageList.value[index].dataId}"
          })?.then((value) {
            // onRefresh();
            removeInteractionMessage(index);
          });
          break;
        case "create_tacit_question": // 创建了（出题）你问我猜
          // 跳转默契一级页面
          Get.toNamed(Routes.tacitPage, parameters: {"sourceIndex": "2"})?.then((value) {
            // onRefresh();
            removeInteractionMessage(index);
          });
          break;
        case "create_tacit_pic_question": // 创建了（出题）你画我猜
        // 跳转默契一级页面
          Get.toNamed(Routes.tacitPage, parameters: {"sourceIndex": "1"})?.then((value) {
            // onRefresh();
            removeInteractionMessage(index);
          });
          break;
        case "create_tacit_perform": // 创建了（出题）你演我猜
        // 跳转默契一级页面
          Get.toNamed(Routes.tacitPage, parameters: {"sourceIndex": "0"})?.then((value) {
            // onRefresh();
            removeInteractionMessage(index);
          });
          break;
        case "create_tacit_audio": // 创建了（出题）你说我猜
        // 跳转默契一级页面
          Get.toNamed(Routes.tacitPage, parameters: {"sourceIndex": "2"})?.then((value) {
            // onRefresh();
            removeInteractionMessage(index);
          });
          break;
        case "answer_tacit_pic_question": // 回答了你画我猜
          // 跳转你画我猜阅卷完成页
          Get.toNamed(Routes.paintingCompletePage, parameters: {
            "id": "${state.interactionMessageList.value[index].dataId}"
          })?.then((value) {
            // onRefresh();
            removeInteractionMessage(index);
          });
          break;
        case "answer_tacit_perform": // 回答了你演我猜
          // 跳转你演我猜阅卷完成页
         final id = state.interactionMessageList.value[index].dataId;
         if (id== null) {
           return;
         }
          Api.post((client) {
            return client.tacitPerformDetail(id);
          }).then((result) async {
            if (result!=null) {
              if (result?.status == 0) {
                Get.toNamed(Routes.actAndGuess,arguments: result,)?.then((value) {
                  // onRefresh();
                  removeInteractionMessage(index);
                });
              }else if (result?.status == 1) {
                Get.toNamed(Routes.actAndGuessDetailResult,arguments: id)?.then((value) {
                  // onRefresh();
                  removeInteractionMessage(index);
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
        // 跳转你说我猜阅卷完成页
          final id = state.interactionMessageList.value[index].dataId;
          if (id== null) {
            return;
          }
          Api.post((client) {
            return client.tacitAudioDetail(id);
          }).then((result) async {
            if (result!=null) {
              if (result?.status == 0) {
                Get.toNamed(Routes.sayAndGuessPage,arguments: result,)?.then((value) {
                  // onRefresh();
                  removeInteractionMessage(index);
                });
              }else if (result?.status == 1) {
                Get.toNamed(Routes.sayAndGuessDetailResult,arguments: id)?.then((value) {
                  // onRefresh();
                  removeInteractionMessage(index);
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
        case "question": // 今日问答
          // 跳转问答一级页面
          Api.post((client) {
            return client.getListQuestions(1, 10);
          }).then((result) async {
            final questionsList = result?.questions ?? [];
            if (questionsList.isNotEmpty) {
              Get.toNamed(Routes.dayQaMainHave)?.then((value) {
                // onRefresh();
                removeInteractionMessage(index);
              });
            } else {
              Get.toNamed(Routes.dayQaMainNot)?.then((value) {
                // onRefresh();
                removeInteractionMessage(index);
              });
            }
          }).catchError((e) {
            if (e is RequestFailException) {
              MyToastUtil.showFormalToast(e.msg);
            } else {
              MyToastUtil.showFormalToast('网络请求出错辣~');
            }
          });
          break;
        case "answer_question": // 回答了今日问答
          Get.toNamed(Routes.dayQaAnswer, arguments: {
            "dayStr": "day1",
            "questionId": state.interactionMessageList.value[index].dataId.toString(),
          })?.then((value){
            // onRefresh();
            removeInteractionMessage(index);
          });
          break;
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 删除互动消息动画
  void removeInteractionMessage(int index) {
    final removedItem = state.interactionMessageList.removeAt(index);
    state.animatedListKey.currentState?.removeItem(
      index,
          (context, animation) => _buildRemovedItem(removedItem, animation),
      duration: const Duration(milliseconds: 300),
    );
  }

  /// 构建被删除项的动画布局
  Widget _buildRemovedItem(InteractionMessageItem item, Animation<double> animation) {
    return SizeTransition(
      sizeFactor: animation,
      child: Stack(
        children: [
          Container(
            height: 90.h,
            margin: const EdgeInsets.only(left: 14, top: 14),
            padding: const EdgeInsets.only(left: 18, right: 22),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/mail_img_6.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.title ?? '',
                  style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_7C565B
                  ),
                ),
                SizedBox(height: 14.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.createTime?.substring(0, 16) ?? '',
                      style: TextStyle(
                          fontSize: 11.sp,
                          color: ColorUtil.color_E8A52F
                      ),
                    ),
                    Image.asset('assets/images/mail_img_7.png'),
                  ],
                )
              ],
            ),
          ),
          Positioned(
            left: 6,
            child: Image.asset(
              'assets/images/mail_img_8.png',
            ),
          )
        ],
      ),
    );
  }

  /// 阅读信件-礼物
  doHttpReadGift(int index) {
    Api.post((client) {
      return client.readPackMessage(state.giftMessageList[index].id!);
    }).then((result) async {
      Get.toNamed(Routes.mailDetaisGiftPage,
          arguments: {
            "bean": state.giftMessageList[index],
            'awards': result?.awards,
            "index" : index
          }
      )?.then((value){
        onCheckTab(2);
        if(state.giftMessageList[index].hasTaken == false){
          state.giftMessageList[index].hasTaken = true;
          state.giftMessageList.refresh();
        }
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }


}
