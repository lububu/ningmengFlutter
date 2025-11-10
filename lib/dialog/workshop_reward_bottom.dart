import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/main.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';
import '../bean/join_detail_bean.dart';
import '../bean/list_award_bean.dart';
import '../bean/sign_contract_result.dart';
import '../core/utils/my_toast_util.dart';
import '../message/message_manager.dart';
import '../net/api.dart';
import '../user/user_center.dart';
import '../utils/Analytics.dart';
import 'gain_rewards_dialog.dart';

Future<dynamic> showWorkshopRewardBottom(int lastActivityId,String lastActivityName,bool hasTaken,double rate,bool isJoin, int startTime, int endTime){
  return Get.bottomSheet(
    isScrollControlled: true,
    enableDrag: false,
    WorkshopRewardBottom(lastActivityId,lastActivityName,hasTaken,rate,isJoin,startTime,endTime),
  );
}

/// 周赛-奖励
class WorkshopRewardBottom extends StatefulWidget {

  /// 活动id
  int lastActivityId;

  /// 上一期活动名称
  String lastActivityName;

  /// 是否领取奖励
  bool hasTaken;

  /// 排名
  double rate;

  /// 上一期是否参赛
  bool isJoin;

  /// 开始时间
  int startTime;

  /// 结束时间
  int endTime;

  WorkshopRewardBottom(this.lastActivityId, this.lastActivityName, this.hasTaken, this.rate, this.isJoin, this.startTime, this.endTime);

  @override
  State<StatefulWidget> createState() {
    return _WorkshopRewardBottomState();
  }
}

class _WorkshopRewardBottomState extends State<WorkshopRewardBottom> {

  final userCenter = Get.find<UserManager>();

  List<ListAward> awardList = [];

  // 日期时间格式
  final formatter = DateFormat('yyyy/MM/dd');

  bool hasTaken = false;

  @override
  void initState() {
    super.initState();
    hasTaken = widget.hasTaken;
    doHttpGetListAwards();
  }

  @override
  void dispose() {
    super.dispose();
  }

  /// 获取奖励列表
  doHttpGetListAwards() {
    Api.post((client) {
      return client.listAwards(widget.lastActivityId);
    }).then((result) async {
      setState(() {
        awardList = result?.items ?? [];
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 获取领取周赛奖励
  doHttpTakeJoinAward() {
    Api.post((client) {
      return client.takeJoinAward(widget.lastActivityId);
    }).then((result) async {
      ssReportSSEEvent("subject_game_gift_suc",
          parameters: {"subject_name": widget.lastActivityName});
      _showRewardsSequentially(result?.awards ?? [],0,);
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 显示奖励弹窗
  void _showRewardsSequentially(List<Awards> rewards, int currentIndex) {
    // 所有奖励显示完毕，更新UI
    if (currentIndex >= rewards.length) {
      setState(() {
        hasTaken = true;
      });
      userCenter.loadFishCount();
      userCenter.modifyProperty();
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_STONE_STORE);
      return;
    }
    showGainRewardsDialog(rewards[currentIndex], endAction: (msg) {
      _showRewardsSequentially(rewards, currentIndex + 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: GestureDetector(
            child: Container(
              color: Colors.transparent,
            ),
            onTap: () {
              Get.back();
            },
          ),
        ),
        Stack(
          children: [
            Column(
              children: [
                Container(
                  width: 375.w,
                  height: 149.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage('assets/images/vote_bottom_top_img1.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  alignment: Alignment.center,
                  padding: EdgeInsets.only(top: 56.w),
                  child: Column(
                    children: [
                      Text(
                        '${widget.lastActivityName}周赛奖励',
                        style: TextStyle(
                            fontSize: 22.sp,
                            color: ColorUtil.color_7C565B,
                            fontWeight: FontWeight.w700,
                            fontFamily: FontFamily.jnbbhFont),
                      ),
                      Text(
                        '${formatter.format(DateTime.fromMillisecondsSinceEpoch(widget.startTime))}-${formatter.format(DateTime.fromMillisecondsSinceEpoch(widget.endTime))}',
                        style: TextStyle(
                            fontSize: 11.sp,
                            color: ColorUtil.color_7C565B,),
                      )
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  color: Colors.white,
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(bottom: 11.w),
                        color: Colors.white,
                      ),
                      MediaQuery.removePadding(
                        context: context,
                        removeTop: true,
                        child: ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Container(
                              height: 80.w,
                              margin: EdgeInsets.only(bottom: 12.w, left: 20.w, right: 20.w),
                              decoration: BoxDecoration(
                                color: ColorUtil.color_FFF7E3,
                                borderRadius: BorderRadius.circular(20.w),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 70.w,
                                    height: 70.w,
                                    decoration: const BoxDecoration(
                                      image: DecorationImage(image:
                                      AssetImage('assets/images/vote_reward_bottom_img_bg.webp'),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    padding: EdgeInsets.only(top: 12.w, bottom: 20.w),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '前',
                                          style: TextStyle(
                                              fontSize: 8.sp,
                                              color: ColorUtil.color_7C565B,
                                              fontFamily: FontFamily.jcytFont
                                          ),
                                        ),
                                        Text(
                                          '${awardList[index].rate}%',
                                          style: TextStyle(
                                              fontSize: 11.sp,
                                              color: ColorUtil.color_7C565B,
                                              fontFamily: FontFamily.jcytFont,
                                              fontWeight: FontWeight.w700
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 17.w,),
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment: (awardList[index].awards ?? []).length == 3 ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
                                      children: _buildRewardItemList(index,awardList[index].awards ?? []),
                                    ),
                                  ),
                                  if ((awardList[index].awards ?? []).length == 3) SizedBox(width: 17.w,)
                                ],
                              ),
                            );
                          },
                          itemCount: awardList.length,
                        ),
                      ),
                      Container(
                        width: 375.w,
                        height: 110.w,
                        padding: EdgeInsets.only(left: 26.w, right: 26.w, top: 12.w),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                                'assets/images/vcm_jli_details_btm.webp'),
                            fit: BoxFit.fill,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 67.w,
                              height: 67.w,
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      'assets/images/home_head_bg1.png'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              padding: const EdgeInsets.all(2),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(14.w),
                                child: Image.network(
                                  userCenter.user?.head ?? '',
                                  width: 90.w,
                                  height: 90.w,
                                  fit: BoxFit.cover,
                                  errorBuilder: (ctx, error, ss) {
                                    return Image.asset(
                                      userCenter.user
                                          ?.defaultHead() ??
                                          assetPath("default_head_1.png"),
                                      width: 90.w,
                                      height: 90.w,
                                      fit: BoxFit.cover,
                                    );
                                  },
                                ),
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Obx(() => Text(
                                  '设计师：${userCenter.rxUser.value?.name}',
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: ColorUtil.color_7C565B,
                                    fontWeight: FontWeight.w700,
                                  ),
                                )),
                                Container(
                                  decoration: BoxDecoration(
                                    color: widget.isJoin ? ColorUtil.color_F5B67F : ColorUtil.color_B7B7B7,
                                    borderRadius: BorderRadius.all(Radius.circular(30)),
                                  ),
                                  margin: EdgeInsets.only(top: 10.w),
                                  padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 1.w, bottom: 1.w),
                                  child: Text(
                                    '${widget.lastActivityName}-周赛排行：${widget.isJoin ? '前${widget.rate}%' : '未参赛'}',
                                    style: TextStyle(
                                      fontSize: 11.sp,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                )
                              ],
                            ),
                            Visibility(
                              visible: widget.isJoin,
                              maintainAnimation: true,
                              maintainSize: true,
                              maintainState: true,
                              child: GestureDetector(
                                child: Stack(
                                  children: [
                                    Image.asset(
                                        hasTaken ? 'assets/images/workshop_reward_bottom_lq_n.webp' : 'assets/images/workshop_reward_bottom_lq_y.webp',
                                        width: 67.w,
                                        height: 67.w,
                                        fit: BoxFit.fill
                                    ),
                                    Positioned(
                                      right: 12.w,
                                      child: Visibility(
                                        visible: hasTaken == false,
                                        child: Image.asset(
                                            'assets/images/tacit_menu_red_img.png',
                                            width: 14.w,
                                            height: 14.w,
                                            fit: BoxFit.fill
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                onTap: (){
                                  if(!hasTaken){
                                    doHttpTakeJoinAward();
                                  }
                                },
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
            Positioned(
                top: 10.w,
                right: 0,
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    padding: EdgeInsets.all(7.w),
                    child: Image.asset(
                        width: 25.w,
                        height: 25.w,
                        fit: BoxFit.fill,
                        assetPath("phone_dialog_close.webp")),
                  ),
                )),
          ],
        )
      ],
    );
  }

  /// 奖励Item数量返回
  List<Widget> _buildRewardItemList(int index, List<Awards> awards) {
    return List.generate(awards.length, (rowIndex) {
      return _buildRewardItem(index,rowIndex);
    });
  }

  /// 奖励Item
  Widget _buildRewardItem(int index, int rowIndex) {

    /// 奖励
    String img = '';
    if(awardList[index].awards?[rowIndex].type != 'furniture'){
      if(awardList[index].awards?[rowIndex].type == 'fish'){
        img = 'assets/images/fish_store_img2.webp';
      }else{
        img = 'assets/images/fish_store_img1.webp';
      }
    }else{
      img = awardList[index].awards?[rowIndex].furniture?.popImg ?? '';
    }
    Widget rewardItem = Image.asset(
      img,
      width: 30.w,
      height: 30.w,
      fit: BoxFit.fill,
    );
    if(awardList[index].awards?[rowIndex].type == 'furniture'){
      rewardItem = Image.network(
        img,
        width: 30.w,
        height: 30.w,
        fit: BoxFit.fill,
      );
    }

    return Container(
      width: 62.w,
      height: 62.w,
      margin: EdgeInsets.only(right: (awardList[index].awards ?? []).length == 3 ? 0.w : 17.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.w),
      ),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: 6.w,
            child: rewardItem,
          ),
          Positioned(
            bottom: 6.w,
            child: Text(
              'x${awardList[index].awards?[rowIndex].count}',
              style: TextStyle(
                  fontSize: 10.sp,
                  color: ColorUtil.color_7C565B,
                  fontWeight: FontWeight.w600
              ),
            ),
          )
        ],
      ),
    );
  }
}
