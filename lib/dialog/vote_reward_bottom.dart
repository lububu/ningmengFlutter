import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';
import '../bean/list_award_bean.dart';
import '../bean/sign_contract_result.dart';
import '../core/utils/my_toast_util.dart';
import '../net/api.dart';

showVoteRewardBottom(int activityId,String activityName) {
  Get.bottomSheet(
    isScrollControlled: true,
    enableDrag: false,
    VoteRewardBottom(activityId,activityName),
  );
}

/// 人气投票-奖励预览
class VoteRewardBottom extends StatefulWidget {

  /// 活动id
  int activityId;

  /// 活动名称
  String activityName;

  VoteRewardBottom(this.activityId, this.activityName);

  @override
  State<StatefulWidget> createState() {
    return _VoteRewardBottomState();
  }
}

class _VoteRewardBottomState extends State<VoteRewardBottom> {

  List<ListAward> awardList = [];

  @override
  void initState() {
    super.initState();
    doHttpGetListAwards();
  }

  @override
  void dispose() {
    super.dispose();
  }

  /// 获取奖励列表
  doHttpGetListAwards() {
    Api.post((client) {
      return client.listAwards(widget.activityId);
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
                        '${widget.activityName}-奖励预览',
                        style: TextStyle(
                            fontSize: 22.sp,
                            color: ColorUtil.color_7C565B,
                            fontWeight: FontWeight.w700,
                            fontFamily: FontFamily.jnbbhFont),
                      ),
                      Text(
                        '次周周一00：00进行结算',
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
                        margin: EdgeInsets.only(bottom: 11.w),
                        color: Colors.white,
                      ),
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
