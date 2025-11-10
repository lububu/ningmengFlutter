import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/dialog/ad_coupon_use_dialog.dart';
import 'package:mika/main.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/utils/channel/ad_utils.dart';
import 'package:mika/utils/task_utils.dart';
import 'package:mika/view/contact/contact_logic.dart';
import 'package:mika/view/widgets/currency_widget.dart';

import '../bean/day_task_bean.dart';
import '../constant/ColorUtil.dart';
import '../core/utils/my_sp_util.dart';
import '../core/utils/my_toast_util.dart';
import '../message/message_manager.dart';
import '../net/api.dart';
import '../route/Routes.dart';
import '../user/user_center.dart';
import '../utils/report_utils.dart';
import 'gain_rewards_dialog.dart';

showTaskDialog(BuildContext context, {Function? onClose}) {
  showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: ColorUtil.color_70A0A0A0,
      useRootNavigator: true,
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: TaskDialog(
            onClose: onClose,
          ),
        );
      });
}

/// 任务弹窗
class TaskDialog extends StatefulWidget {
  Function? onClose;

  TaskDialog({
    Key? key,
    this.onClose,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _TaskDialogState();
  }
}

class _TaskDialogState extends State<TaskDialog>
    with SingleTickerProviderStateMixin {
  final UserManager _userManager = Get.find<UserManager>();
  StreamSubscription? _listen;

  late AnimationController _controller;
  late Animation<double> _animation;

  // 今日任务列表
  List<ToDayTask> toDayTaskList = [];

  var takeCount = 0;
  var totalCount = -1;

  // 今日是否点击了右上角lottie动画
  var toDayClickLottie = false;

  // 是否显示顶部小鱼干布局
  var isShowGameCurrency = true;

  @override
  void initState() {
    super.initState();
    ssReportSSEEvent("task_page_im");

    _listen = _userManager.todayTaskCache.listen(onTaskFinishChange);

    final date = MySPUtil.get("task_lottie_click");
    if (date != null && date == Jiffy.now().format(pattern: "yyyy-MM-dd")) {
      setState(() {
        toDayClickLottie = true;
      });
    }

    MessageManager.syncStatusMessage(MessageManager.MESSAGE_ONLINE_FRESH);

    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..forward();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (globalStoreData.toDayTaskList.value.isEmpty) {
          _getDayTasks();
        } else {
          _mergeList();
        }
      } else if (status == AnimationStatus.dismissed) {
        Get.back();
      }
    });

    // 使用弹性曲线动画（可替换为其他曲线）bounceIn
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _listen?.cancel();
    super.dispose();
  }

  // 任务刷新
  onTaskFinishChange(Map<String, int> cache) {
    _mergeList();
  }

  // 对任务数据进行处理合并
  _mergeList() {
    // 已完成任务
    List<ToDayTask> completeTasks = [];
    // 未完成任务-可领取
    List<ToDayTask> notReceiveTasks = [];
    // 未完成任务-不可领取
    List<ToDayTask> notTasks = [];

    for (var item in globalStoreData.toDayTaskList.value) {
      if (item.place == "task") {
        if (globalStoreData.toDayTaskIdList.value.contains(item.id)) {
          completeTasks.add(item);
        } else {
          if (item.completedNum != item.times) {
            notTasks.add(item);
          } else {
            notReceiveTasks.add(item);
          }
        }
      }
    }

    // 未完成任务、已完成任务临时排序，生成新列表
    final sortTasks = [...notReceiveTasks, ...notTasks, ...completeTasks];
    setState(() {
      takeCount = completeTasks.length;
      totalCount = max(1, sortTasks.length);
      toDayTaskList = sortTasks;
    });

    for (var item in toDayTaskList) {
      if (item.type == "ad") {
        if (item.completedNum != item.times) {
          print("广告：：${item.title}");
          ssReportSSEEvent("ad_entrance_im", parameters: {
            "advertising_name": "每日任务",
            "advertising_type": "激励"
          });
        }
      }
    }
  }

  /// 获取每日任务
  _getDayTasks() {
    Api.post((client) {
      return client.getDayTasks();
    }).then((result) async {
      result?.transDecoration();

      final toDayTaskDate = MySPUtil.get("toDayTaskDate");
      final toDay = Jiffy.now().format(pattern: 'yyyy-MM-dd');
      if (toDay != toDayTaskDate) {
        globalStoreData.toDayTaskList.clear();
        globalStoreData.toDayTaskIdList.clear();
        _userManager.todayTaskCache.clear();
        MySPUtil.set("toDayTaskDate", toDay);
      }

      globalStoreData.toDayTaskList.value =
          result?.items?.where((e) => e.place == "task").toList() ?? [];
      globalStoreData.toDayTaskIdList.value = result?.userTaskIds ?? [];
      globalStoreData.toDayTaskList.refresh();
      globalStoreData.toDayTaskIdList.refresh();

      final List<ToDayTask> todayList = globalStoreData.toDayTaskList.value;
      todayList.forEach((element) {
        element.completedNum = min(
            _userManager.todayTaskCache.value[element.type] ?? 0,
            element.times ?? 0);
      });
      final task = todayList.firstWhereOrNull((element) =>
          element.isTaked == false &&
          ((element.completedNum ?? 0) >= (element.times ?? 0)));
      globalStoreData.redPoint.hasNewFinishTask.value = task != null;

      _mergeList();
    }).catchError((e) {});
  }

  /// 领取每日任务奖励
  _completeTask(ToDayTask task) {
    Api.post((client) {
      return client.completeTask(task.id!);
    }).then((result) async {
      if (task.type == "ad") {
        reportAwardsFish("任务-广告", result?.awards);
      } else {
        reportAwardsFish("任务-普通", result?.awards);
      }
      reportAwardFurniture("任务", result?.awards);
      ssReportSSEEvent("task_page_get", parameters: {"task_name": task.title});
      if (task.award?.type == "furniture") {
        /*ssReportSSEEvent("task_page_get",
            parameters: {"task_name": task.title});*/
        if (task.award?.type == "furniture") {
          Get.find<UserManager>().loadMyFurniture();
          MessageManager.syncStatusMessage(
              MessageManager.MESSAGE_FRESH_FURNITURE);
          if (task.type == "ad") {
            ssReportSSEEvent("ad_award_get", parameters: {
              "advertising_name": "每日任务",
              "award": "${task.award?.furniture?.name}"
            });
          }
        } else if (task.award?.type == "fish") {
          if (task.type == "ad") {
            ssReportSSEEvent("ad_award_get", parameters: {
              "advertising_name": "每日任务",
              "award": "小鱼干${task.award?.count}"
            });
          }
        }
        Get.find<UserManager>().loadFishCount();
        MessageManager.syncStatusMessage(
            MessageManager.MESSAGE_FRESH_FISH_COUNT);
      }
      showGainRewardsDialog(result!.awards![0], endAction: (msg) {
        setState(() {
          isShowGameCurrency = true;
        });
        task.finishDecorationCache();
        task.isTaked = true;
        globalStoreData.toDayTaskList.forEach((item) {
          if (item.id == task.id) {
            item.isTaked = true;
          }
        });

        globalStoreData.toDayTaskList.refresh();
        _completeTaskRefresh(task);
      });
      setState(() {
        isShowGameCurrency = false;
      });
    }).catchError((e) {});
  }

  /// 领取每日任务奖励
  _completeAllTask() {
    Api.post((client) {
      return client.completeAllTask();
    }).then((result) async {
      if (result == null) {
        return;
      }
      MySPUtil.set(
          "task_lottie_click", Jiffy.now().format(pattern: "yyyy-MM-dd"));
      setState(() {
        toDayClickLottie = true;
        isShowGameCurrency = false;
      });
      showGainRewardsDialog(result!.awards![0], endAction: (msg) {
        setState(() {
          isShowGameCurrency = true;
        });
      });
    }).catchError((e) {});
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (_, __) {
          _controller.reverse();
        },
        child: Stack(
          children: [
            GestureDetector(
                onTap: () {
                  _controller.reverse();
                },
                child: Container(
                  color: Colors.transparent,
                )),
            Center(
              child: Stack(
                children: [
                  AnimatedBuilder(
                    animation: _animation,
                    builder: (context, child) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // 顶部小鱼干数量,
                          Visibility(
                            visible: isShowGameCurrency,
                            maintainAnimation: true,
                            maintainSize: true,
                            maintainState: true,
                            child: Container(
                              padding:
                                  EdgeInsets.only(right: 19.w, bottom: 20.w),
                              child: _buildGameCurrency(),
                            ),
                          ),
                          // 顶部卷轴装饰
                          _buildScrollTop(),
                          // 可展开的内容区域
                          ClipRect(
                            child: Align(
                              heightFactor: _animation.value, // 高度因子控制展开
                              child: _buildContent(),
                            ),
                          ),
                          // 底部卷轴装饰
                          _buildScrollBottom(),
                        ],
                      );
                    },
                  ),
                ],
              ),
            )
          ],
        ));
  }

  /// 游戏币
  Widget _buildGameCurrency() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 12.w,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            Get.toNamed(Routes.fishStore,
                preventDuplicates: false,
                arguments: {"index": 0, "entranceName": "任务顶部"});
          },
          child: FishWidget(),
        ),
        GestureDetector(
          onTap: () {
            Get.toNamed(Routes.fishStore,
                preventDuplicates: false,
                arguments: {"index": 1, "entranceName": "任务顶部"});
          },
          child: DiamondWidget(),
        )
      ],
    );
  }

  // 卷轴顶部
  Widget _buildScrollTop() {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          height: 74.h,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/task_top_img.png'),
              fit: BoxFit.fill,
            ),
          ),
        ),
        Positioned(
          bottom: 2,
          child: Text(
            'Mika清单',
            style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: ColorUtil.color_7C565B),
          ),
        )
      ],
    );
  }

  // 卷轴底部
  Widget _buildScrollBottom() {
    return Column(
      children: [
        Container(
          height: 74.h,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/task_btm_img.webp'),
              fit: BoxFit.fill,
            ),
          ),
        ),
        SizedBox(
          height: 8.h,
        ),
        GestureDetector(
          child: Container(
            padding:
                const EdgeInsets.only(top: 8, bottom: 8, left: 50, right: 50),
            color: Colors.transparent,
            child: Image.asset(
              'assets/images/login_dialog_one_close.webp',
              width: 35.w,
              height: 35.w,
              fit: BoxFit.fill,
            ),
          ),
          onTap: () {
            _controller.reverse();
          },
        )
      ],
    );
  }

  // 内容区域
  Widget _buildContent() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/task_content_img.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 434.h,
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(
                      top: 12, bottom: 12, left: 52, right: 45),
                  child: Row(
                    children: [
                      Expanded(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              height: 24.h,
                              alignment: Alignment.centerLeft,
                              decoration: const BoxDecoration(
                                color: ColorUtil.color_EDEDED,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12)),
                              ),
                              padding: const EdgeInsets.all(4),
                              child: FractionallySizedBox(
                                widthFactor: (takeCount == 0 || totalCount == 0)
                                    ? 0.0
                                    : (takeCount / totalCount).clamp(0.0, 1.0),
                                // 60% 父级宽度
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(30),
                                  child: Container(
                                    color: const Color(0xffB8E9FA),
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              '$takeCount/${totalCount == -1 ? 0 : totalCount}',
                              style: TextStyle(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w700,
                                  color: ColorUtil.color_7C565B),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 8.w,
                      ),
                      _returnTopLottie()
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(
                    bottom: 12,
                    left: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/my_h_new.webp',
                        width: 110.w,
                        height: 1.h,
                        fit: BoxFit.fill,
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      Text(
                        '0点重置',
                        style: TextStyle(
                            fontSize: 12.sp,
                            color: ColorUtil.color_407C565B,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      Image.asset(
                        'assets/images/my_h_new.webp',
                        width: 110.w,
                        height: 1.h,
                        fit: BoxFit.fill,
                      )
                    ],
                  ),
                  /*child: Image.asset(asd
                    'assets/images/my_h.png',
                    width: 285.w,
                    height: 1.h,
                    fit: BoxFit.fill,
                  ),*/
                ),
                Expanded(
                  child: MediaQuery.removePadding(
                    context: context,
                    removeTop: true,
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        return Stack(
                          children: [
                            _buildTaskItem(index),
                            Visibility(
                              visible:
                                  _isCompletedTask(toDayTaskList[index].id!),
                              child: _buildCompleteCover(index),
                            )
                          ],
                        );
                      },
                      itemCount: toDayTaskList.length,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 任务Item
  Widget _buildTaskItem(int index) {
    return GestureDetector(
        child: Container(
          height: 68.h,
          margin: EdgeInsets.only(
              top: index == 0 ? 12 : 4, bottom: 12, left: 52, right: 45),
          padding: const EdgeInsets.only(left: 4, right: 12, bottom: 10),
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/task_bg2.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: Row(
            children: [
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Container(
                      width: 54.w,
                      height: 54.h,
                      margin: const EdgeInsets.only(bottom: 6),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/task_bg1.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: toDayTaskList[index].award!.type == 'fish'
                          ? Image.asset(
                              'assets/images/task_linshi_img.png',
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.network(
                                  toDayTaskList[index].award!.furniture!.img!,
                                  width: 26.w,
                                  height: 26.h,
                                  fit: BoxFit.contain,
                                )
                              ],
                            )),
                  Text(
                    '*${toDayTaskList[index].award?.count}',
                    style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                        color: ColorUtil.color_7C565B),
                  )
                ],
              ),
              SizedBox(
                width: 15.w,
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${toDayTaskList[index].title}',
                          style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w700,
                              color: ColorUtil.color_7C565B),
                        ),
                        Visibility(
                          visible: !_isCompletedTask(toDayTaskList[index].id!),
                          child: Image.asset(
                            toDayTaskList[index].completedNum !=
                                    toDayTaskList[index].times
                                ? toDayTaskList[index].type == "both_online"
                                    ? 'assets/images/task_lq_not.png'
                                    : 'assets/images/task_qw.png'
                                : 'assets/images/task_lq.png',
                            width: 54.w,
                            height: 26.h,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 4.h,
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          height: 18.h,
                          child: ClipRRect(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10)),
                            child: LinearProgressIndicator(
                              value:
                                  _isCompletedTask(toDayTaskList[index].id!) ==
                                          true
                                      ? double.tryParse(
                                          "${toDayTaskList[index].times}")
                                      : toDayTaskList[index].times == 0
                                          ? 1.0
                                          : (toDayTaskList[index]
                                                      .completedNum! /
                                                  toDayTaskList[index].times!)
                                              .clamp(0.0, 1.0),
                              /*value: toDayTaskList[index].times != 0
                              ? toDayTaskList[index].completedNum! /
                                  toDayTaskList[index].times!
                              : 1 / 1,*/ // item进度值
                              backgroundColor: ColorUtil.color_FAF0E1,
                              color: ColorUtil.color_B6DA87,
                            ),
                          ),
                        ),
                        Text(
                          '${_isCompletedTask(toDayTaskList[index].id!) == true ? toDayTaskList[index].times : toDayTaskList[index].completedNum ?? 0}/${toDayTaskList[index].times}',
                          style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w700,
                              color: ColorUtil.color_7C565B),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        onTap: () {
          if (toDayTaskList[index].completedNum != toDayTaskList[index].times) {
            _doTasks(toDayTaskList[index].type!, toDayTaskList[index]);
          } else {
            _completeTask(toDayTaskList[index]);
          }
        });
  }

  /// 完成覆盖组件
  Widget _buildCompleteCover(int index) {
    return Container(
      margin: EdgeInsets.only(
          top: index == 0 ? 8 : 0, bottom: 12, left: 52, right: 41),
      height: 72.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            width: 62.w,
            height: 62.w,
            margin: const EdgeInsets.only(right: 8, top: 5),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/task_complete_img.webp'),
                fit: BoxFit.fill,
              ),
            ),
          )
        ],
      ),
    );
    /*return Container(
      margin: EdgeInsets.only(
          top: index == 0 ? 8 : 0, bottom: 12, left: 52, right: 41),
      height: 72.h,
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          Container(
            height: 68.h,
            margin: const EdgeInsets.only(top: 4, right: 4),
            decoration: BoxDecoration(
              color: ColorUtil.color_60A0A0A0,
              borderRadius: BorderRadius.circular(13),
            ),
          ),
          Image.asset(
            'assets/images/task_wc_img.png',
            fit: BoxFit.fill,
          )
        ],
      ),
    );*/
  }

  /// 顶部右侧动画图片
  Widget _returnTopLottie() {
    if (totalCount != -1) {
      if (takeCount != totalCount) {
        return Image.asset(
          width: 28.w,
          height: 28.w,
          'assets/images/task_not.webp',
          fit: BoxFit.fill,
        );
      } else {
        if (toDayClickLottie) {
          return Image.asset(
            width: 28.w,
            height: 28.w,
            'assets/images/task_not.webp',
            fit: BoxFit.fill,
          );
        } else {
          return GestureDetector(
            child: Container(
              width: 28.w,
              height: 28.h,
              child: LottieBuilder.asset(
                "assets/lottie/heart/data.json",
                repeat: true,
              ),
            ),
            onTap: () {
              // ssReportSSEEvent("growth_suc");
              _completeAllTask();
            },
          );
        }
      }
    } else {
      return Container(
        width: 28.w,
        height: 28.h,
      );
    }
  }

  /// 完成任务刷新
  _completeTaskRefresh(ToDayTask task) {
    final unTakeTask = globalStoreData.toDayTaskList
        .firstWhereOrNull((element) => !element.isTaked!);
    if (unTakeTask == null) {
      finishTask("compelte_task");
      finishTask("complete_task");
    }
    globalStoreData.toDayTaskIdList.value.add(task.id!);
    globalStoreData.toDayTaskIdList.refresh();
    _mergeList();
  }

  /// 判断任务是否已经完成
  bool _isCompletedTask(int id) {
    var isCompleted = false;
    if (globalStoreData.toDayTaskIdList.value.isNotEmpty) {
      isCompleted = globalStoreData.toDayTaskIdList.value.contains(id);
    }
    return isCompleted;
  }

  /// 做任务
  _doTasks(String type, ToDayTask task) {
    ssReportSSEEvent("task_page_ck", parameters: {"task_name": task.title});
    switch (type) {
      case "diary": //记录今天的心情日记
        Get.toNamed(Routes.selectDiary, preventDuplicates: false);
        break;
      case "ad": //看广告
        canUseAdCoupon("日常任务", (value) {
          if (value) {
            finishTask("ad");
            ssReportSSEEvent('Ad_free_suc', parameters: {
              'advertising_name': '每日任务',
              'number_remaining':
                  '${globalStoreData.mProperty.value?.adCoupon ?? 0}'
            });
          } else {
            ssReportSSEEvent('ad_request_user', parameters: {
              'advertising_name': '每日任务',
              'advertising_type': '激励广告'
            });
            AdUtils.showAdWithExtra('每日任务', (model) {
              print("广告object");
              finishTask("ad");
            }, (code, msg) {});
          }
        });
        break;
      case "decoration_1" ||
            "decoration_2" ||
            "decoration_3" ||
            "decoration_4" ||
            "decoration_5": //去装修
        widget.onClose!();
        Get.back();
        break;
      case "question": //完成问答
        doHttpToDayQuestionsList(task.id!.toString());
        break;
      case "chat": //找ta哔哔一下
        openChat();
        break;
      case "tacit_question": //发起默契问答
        Get.toNamed(Routes.tacitPage, preventDuplicates: false);
        break;
      case "tacit_picture": //发起你画我猜
        Get.toNamed(Routes.tacitPage, preventDuplicates: false);
        break;
      case "tacit_perform": //发起你演我猜
        Get.toNamed(Routes.tacitPage, preventDuplicates: false);
        break;
      case "both_online": //两人同时在线（搜索MESSAGE_ONLINE查看，由于是接收消息通知，此处不做处理）
        break;
    }
  }

  /// 获取今日问答列表
  doHttpToDayQuestionsList(String id) {
    Api.post((client) {
      return client.getListQuestions(1, 10);
    }).then((result) async {
      final questionsList = result?.questions ?? [];
      if (questionsList.isNotEmpty) {
        Get.toNamed(Routes.dayQaMainHave, preventDuplicates: false);
      } else {
        Get.toNamed(Routes.dayQaMainNot, preventDuplicates: false);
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
