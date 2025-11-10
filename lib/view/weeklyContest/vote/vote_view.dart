import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';

import '../../../bean/vote_detail_bean.dart';
import '../../../constant/ColorUtil.dart';
import '../../../dialog/competition_creation_bottom.dart';
import '../../../dialog/vote_bottom.dart';
import '../../../dialog/vote_reward_bottom.dart';
import '../../../dialog/workshop_offering_details_bottom.dart';
import '../../../dialog/workshop_reward_bottom.dart';
import '../../../dialog/workshop_submit_bottom.dart';
import 'vote_logic.dart';
import 'vote_state.dart';

/// 主题周赛-人气投票
class VotePage extends StatelessWidget {
  VotePage({Key? key}) : super(key: key);

  final VoteLogic logic = Get.put(VoteLogic());
  final VoteState state = Get.find<VoteLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [ColorUtil.color_FDFDFD, ColorUtil.color_FFFCF0],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            children: [
              _buildTitleBar(context),
              _buildVoteInfo(),
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: Stack(
                    children: [
                      _buildMagicBgImage(),
                      Column(
                        children: [
                          _buildMiddleLayout(),
                          _buildVoteLayout(context),
                          _buildBottomLayout()
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
        _buildBottomOcclusionImage()
      ],
    );
  }

  /// 标题栏
  Widget _buildTitleBar(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 46.w,
      padding: EdgeInsets.only(right: 18.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 返回
          GestureDetector(
            child: Container(
              height: 44.w,
              color: Colors.transparent,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 18, right: 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/back_img.png',
                  )
                ],
              ),
            ),
            onTap: () {
              Get.back();
            },
          ),
          Row(
            children: [
              Image.asset(
                'assets/images/vcm_vote_title_img.webp',
                width: 16.w,
                height: 16.w,
                fit: BoxFit.fill,
              ),
              Obx(() => Text(
                '${state.detailBean.value?.activity?.name}-人气投票',
                style: TextStyle(
                    fontSize: 28.sp,
                    color: ColorUtil.color_7C565B,
                    fontWeight: FontWeight.w700,
                    fontFamily: "jnbbhFont"
                ),
              )),
              Image.asset(
                'assets/images/vcm_vote_title_img.webp',
                width: 16.w,
                height: 16.w,
                fit: BoxFit.fill,
              )
            ],
          ),
          Container(
            height: 44.w,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(left: 8, right: 18),
          )
        ],
      ),
    );
  }

  /// 顶部投票信息
  Widget _buildVoteInfo() {
    return Container(
      margin: EdgeInsets.only(left: 51.w, right: 51.w, top: 7.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            decoration: const BoxDecoration(
              color: ColorUtil.color_18E37C93,
              borderRadius: BorderRadius.all(Radius.circular(30)),
            ),
            padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 1.w, bottom: 1.w),
            child: Obx(() => Text(
              state.detailBean.value != null ? '设计师：${state.detailBean.value?.champion?.userName}' : '',
              style: TextStyle(
                fontSize: 12.sp,
                color: ColorUtil.color_7C565B,
                fontWeight: FontWeight.w600,
              ),
            )),
          ),
          Container(
            decoration: const BoxDecoration(
              color: ColorUtil.color_18E37C93,
              borderRadius: BorderRadius.all(Radius.circular(30)),
            ),
            padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 1.w, bottom: 1.w),
            child: Obx(() => Text(
                state.detailBean.value != null ?'人气值：${state.detailBean.value?.champion?.voteCount}' : '',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: ColorUtil.color_7C565B,
                  fontWeight: FontWeight.w600,
                )),
            ),
          )
        ],
      ),
    );
  }

  /// 魔法背景图
  Widget _buildMagicBgImage() {
    return Positioned(
      top: 60.w,
      child: Image.asset(
        'assets/images/vcm_vote_mofa.webp',
        width: 386.w,
        height: 386.w,
        fit: BoxFit.fill,
      ),
    );
  }

  /// 中间作品布局
  Widget _buildMiddleLayout() {
    return SizedBox(
      width: double.infinity,
      height: 470.w,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            bottom: 0,
            child: Container(
              width: 317.w,
              height: 154.w,
              padding: EdgeInsets.only(bottom: 4.w),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image:
                  AssetImage('assets/images/vcm_vote_qingcao.webp'),
                  fit: BoxFit.fill,
                ),
              ),
              alignment: Alignment.bottomCenter,
              child: Text(
                '本周累计投票奖励',
                style: TextStyle(
                    fontSize: 12.sp,
                    color: ColorUtil.color_7A8335
                ),
              ),
            ),
          ),
          Positioned(
            top: 61.w,
            child: Obx(() => state.detailBean.value != null ? Image.network(
              '${state.detailBean.value?.champion?.img}',
              width: 228.w,
              height: 374.w,
              fit: BoxFit.fill,
            ) : SizedBox(width: 228.w, height: 409.w,)),
          ),
          Positioned(
            child: Image.asset(
              'assets/images/vcm_vote_fangzi.webp',
              width: 300.w,
              height: 450.w,
              fit: BoxFit.fill,
            ),
          )
        ],
      ),
    );
  }

  /// 投票布局
  Widget _buildVoteLayout(BuildContext context) {
    return SizedBox(
      height: 40.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 252.w,
            height: 8.w,
            color: ColorUtil.color_FFEDD3,
            margin: EdgeInsets.only(left: 33.w, right: 33.w),
          ),
          MediaQuery.removePadding(
            context: context,
            removeTop: true,
            child: Obx(() => state.detailBean.value != null ? ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return _buildVoteItem(state.detailBean.value!.voteAwards![index]);
              },
              itemCount: state.detailBean.value?.voteAwards?.length,
            ) : Container(
              height: 50.w,
            )),
          )
        ],
      ),
    );
  }

  /// 投票-已领取
  Widget _buildVoteReceivedItem(Vote_awards award) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 40.w,
          height: 40.w,
          margin: EdgeInsets.only(left: 4.w, right: 4.w),
          decoration: const BoxDecoration(
            color: ColorUtil.color_F3EFEA,
            borderRadius: BorderRadius.all(Radius.circular(30)),
          ),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Positioned(
                top: 4.w,
                child: Opacity(
                  opacity: 0.22,
                  child: Image.asset(
                    award.awards?[0].type == 'fish' ? 'assets/images/fish_store_img2.webp' : 'assets/images/fish_store_img1.webp',
                    width: 16.w,
                    height: 16.w,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              Positioned(
                bottom: 4.w,
                child: Text(
                  '${award.awards?[0].count}',
                  style: TextStyle(
                      fontSize: 10.sp,
                      color: ColorUtil.color_D8CEC9,
                      fontWeight: FontWeight.w600
                  ),
                ),
              )
            ],
          ),
        ),
        Image.asset(
          'assets/images/vcm_vote_gou_img.webp',
          width: 28.w,
          height: 20.w,
          fit: BoxFit.fill,
        )
      ],
    );
  }

  /// 投票-可领取
  Widget _buildVoteCanReceivedItem(Vote_awards award) {
    return GestureDetector(
      child: Container(
        width: 40.w,
        height: 40.w,
        margin: EdgeInsets.only(left: 4.w, right: 4.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.all(Radius.circular(30)),
          border: Border.all(
            color: ColorUtil.color_FAC872,
            width: 3.w,
          ),
        ),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned(
              top: 2.w,
              child: Image.asset(
                award.awards?[0].type == 'fish' ? 'assets/images/fish_store_img2.webp' : 'assets/images/fish_store_img1.webp',
                width: 16.w,
                height: 16.w,
                fit: BoxFit.fill,
              ),
            ),
            Positioned(
              bottom: 2.w,
              child: Text(
                '${award.awards?[0].count}',
                style: TextStyle(
                    fontSize: 10.sp,
                    color: ColorUtil.color_7C565B,
                    fontWeight: FontWeight.w600
                ),
              ),
            )
          ],
        ),
      ),
      onTap: (){
        logic.doHttpTakeVotedAward(award.id ?? 0);
      },
    );
  }

  /// 投票不可领取
  Widget _buildVoteCannotReceivedItem(Vote_awards award) {
    return Container(
      width: 40.w,
      height: 40.w,
      margin: EdgeInsets.only(left: 4.w, right: 4.w),
      decoration: const BoxDecoration(
        color: ColorUtil.color_FFEDD3,
        borderRadius: BorderRadius.all(Radius.circular(30)),
      ),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: 4.w,
            child: Image.asset(
              award.awards?[0].type == 'fish' ? 'assets/images/fish_store_img2.webp' : 'assets/images/fish_store_img1.webp',
              width: 16.w,
              height: 16.w,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            bottom: 4.w,
            child: Text(
              '${award.awards?[0].count}',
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

  /// 投票item返回
  Widget _buildVoteItem(Vote_awards award) {
    Widget widget = SizedBox(width: 40.w, height: 40.w,);
    if((state.detailBean.value?.voteUser?.voteCount ?? 0) >= (award.count ?? 0)){
      if((state.detailBean.value?.voteUser?.takenAwardIds ?? []).contains(award.id)){
        widget = _buildVoteReceivedItem(award);
      }else{
        widget = _buildVoteCanReceivedItem(award);
      }
    }else{
      widget = _buildVoteCannotReceivedItem(award);
    }
    return widget;
  }

  /// 底部操作布局
  Widget _buildBottomLayout() {
    return Container(
      margin: EdgeInsets.only(top: 4.w, left: 34.w, right: 34.w),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                child: Image.asset(
                  'assets/images/vcm_vote_left_img.webp',
                  width: 68.w,
                  height: 68.w,
                  fit: BoxFit.fill,
                ),
                onTap: () {
                  showCompetitionCreationBottom(
                      state.detailBean.value?.activity?.startTime ?? 0,
                      state.detailBean.value?.activity?.endTime ?? 0,
                      state.detailBean.value?.activity?.name ?? ''
                  );
                },
              ),
              GestureDetector(
                child: Container(
                  width: 141.w,
                  height: 55.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/vcm_vote_center_img.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 2.w,),
                      Text(
                        '去投票',
                        style: TextStyle(
                            fontSize: 15.sp,
                            color: ColorUtil.color_7C565B,
                            fontWeight: FontWeight.w700,
                            fontFamily: "jnbbhFont"
                        ),
                      ),
                      Obx(() => Text(
                        state.detailBean.value != null
                            ? '(${state.detailBean.value?.voteUser?.todayCount}/${state.detailBean.value?.voteUser?.limitCount})'
                            : '',
                        style: TextStyle(
                            fontSize: 11.sp,
                            color: ColorUtil.color_CB8004,
                            fontFamily: "jcytFont"
                        ),
                      ))
                    ],
                  ),
                ),
                onTap: (){
                  showVoteBottom(
                    state.detailBean.value?.activity?.id ?? 0,
                    state.detailBean.value?.activity?.name ?? '',
                    state.detailBean.value?.voteUser?.todayCount ?? 0,
                    state.detailBean.value?.voteUser?.limitCount ?? 0
                  ).then((value){
                    if(value != null){
                      state.detailBean.update((bean){
                        bean?.voteUser = value;
                      });
                    }
                  });
                },
              ),
              GestureDetector(
                child: Image.asset(
                  'assets/images/vcm_vote_right_img.webp',
                  width: 68.w,
                  height: 68.w,
                  fit: BoxFit.fill,
                ),
                onTap: (){
                  showVoteRewardBottom(
                    state.detailBean.value?.activity?.id ?? 0,
                    state.detailBean.value?.activity?.name ?? ''
                  );
                },
              )
            ],
          ),
          Obx(() =>  Visibility(
            visible: state.countdownText.value != '',
            child: Container(
              decoration: const BoxDecoration(
                color: ColorUtil.color_FFEDD3,
                borderRadius: BorderRadius.all(Radius.circular(30)),
              ),
              padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 1.w, bottom: 1.w),
              child: Text(
                state.countdownText.value,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: ColorUtil.color_C39447,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ))
        ],
      ),
    );
  }

  /// 底部遮挡图片
  Widget _buildBottomOcclusionImage() {
    return Positioned(
      bottom: 0,
      child: Stack(
        children: [
          Container(
            width: 375.w,
            height: 68.w,
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              'assets/images/vcm_btm_img.webp',
              width: double.infinity,
              height: 51.w,
              fit: BoxFit.fill,
            ),
          ),
        ],
      ),
    );
  }
}
