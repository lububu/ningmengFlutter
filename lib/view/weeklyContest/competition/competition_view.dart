import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/route/Routes.dart';
import 'package:mika/utils/utils.dart';

import '../../../bean/sign_contract_result.dart';
import '../../../constant/ColorUtil.dart';
import '../../../dialog/competition_creation_bottom.dart';
import '../../../dialog/gain_rewards_dialog.dart';
import '../../../dialog/workshop_reward_bottom.dart';
import '../../../message/message_manager.dart';
import 'competition_logic.dart';
import 'competition_state.dart';

/// 主题周赛-主题周赛
class CompetitionPage extends StatelessWidget {
  CompetitionPage({Key? key}) : super(key: key);

  final CompetitionLogic logic = Get.put(CompetitionLogic());
  final CompetitionState state = Get.find<CompetitionLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Obx(() => state.detailBean.value != null && state.detailBean.value!.activity!.detailImg!.isNotEmpty ? Container(
          width: double.infinity,
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(state.detailBean.value?.activity?.detailImg ?? ''),
              fit: BoxFit.contain,
            ),
          ),
        ) : Container()),
        _buildTopLayout(),
        _buildBottomLayout(),
        _buildBottomOcclusionImage()
      ],
    );
  }

  /// 顶部布局
  Widget _buildTopLayout() {
    return Container(
      width: 375.w,
      height: 153.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/competition_top_bg.webp'),
          fit: BoxFit.fill,
        ),
      ),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: -230.w,
            child: Image.asset(
              'assets/images/competition_top_img.webp',
              width: 375.w,
              height: 377.w,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: double.infinity,
            height: state.statusBarHeight.value + 46.w,
            padding:
                EdgeInsets.only(top: state.statusBarHeight.value, right: 18.w),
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
                      state.detailBean.value != null ? '${state.detailBean.value?.activity?.name}-主题周赛' : '',
                      style: TextStyle(
                          fontSize: 28.sp,
                          color: ColorUtil.color_7C565B,
                          fontWeight: FontWeight.w700,
                          fontFamily: "jnbbhFont"),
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
          ),
          Positioned(
            top: 100.w,
            child: Obx(() => Visibility(
              visible: state.countdownText.value != '',
              child: Container(
                width: 100.w,
                height: 22.w,
                decoration: BoxDecoration(
                  color: ColorUtil.color_FEF2DC,
                  borderRadius: BorderRadius.circular(16.w),
                ),
                alignment: Alignment.center,
                child: Text(
                  state.countdownText.value,
                  style: TextStyle(
                      fontSize: 12.sp,
                      color: ColorUtil.color_C39447,
                      fontWeight: FontWeight.w600,
                      fontFamily: FontFamily.jcytFont),
                ),
              ),
            )),
          )
        ],
      ),
    );
  }

  /// 底部操作布局
  Widget _buildBottomLayout() {
    return Positioned(
      bottom: 20.w,
      child: Container(
        width: 375.w,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [ColorUtil.color_00FFFFFF, ColorUtil.color_52FDF1DA],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding:
            EdgeInsets.only(top: 20.w, bottom: 80.w, left: 30.w, right: 30.w),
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
                      state.detailBean.value?.lastActivity?.startTime ?? 0,
                      state.detailBean.value?.lastActivity?.endTime ?? 0,
                      state.detailBean.value?.lastActivity?.name ?? ''
                    );
                  },
                ),
                GestureDetector(
                  child: Container(
                    width: 141.w,
                    height: 55.w,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                            'assets/images/vcm_vote_center_img.webp'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    padding: EdgeInsets.only(bottom: 12.w),
                    alignment: Alignment.center,
                    child: Obx(() => Text(
                      logic.getButtonText(),
                      style: TextStyle(
                          fontSize: 18.sp,
                          color: ColorUtil.color_7C565B,
                          fontWeight: FontWeight.w700,
                          fontFamily: "jnbbhFont"),
                    )),
                  ),
                  onTap: () {
                    final id = state.detailBean.value?.activity?.id ?? 0;
                    if (id == 0) {
                      MyToastUtil.showFormalToast("获取活动失败");
                      return;
                    }
                    Get.toNamed(Routes.weeklyDecoration, parameters: {
                      "decoration": state.detailBean.value?.joinUser?.decoration ?? "",
                      "activityId":id.toString(),
                      "name":"${state.detailBean.value?.activity?.name}",
                      "startTime":"${state.detailBean.value?.activity?.startTime}",
                      "endTime":"${state.detailBean.value?.activity?.endTime}"
                    })?.then((value){
                      if (value == true) {
                        logic.doHttpGetCompetitionDetail();
                      }
                    });
                  },
                ),
                Obx(() => state.detailBean.value?.lastActivity != null ? GestureDetector(
                  child: Stack(
                    children: [
                      Image.asset(
                        'assets/images/competition_jl.webp',
                        width: 68.w,
                        height: 68.w,
                        fit: BoxFit.fill,
                      ),
                      Positioned(
                        right: 10.w,
                        child: Visibility(
                          visible: state.detailBean.value?.lastJoinUser?.hasTaken == false,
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
                  onTap: () {
                    showWorkshopRewardBottom(
                        state.detailBean.value?.lastActivity?.id ?? 0,
                        state.detailBean.value?.lastActivity?.name ?? '',
                        state.detailBean.value?.lastJoinUser?.hasTaken ?? false,
                        state.detailBean.value?.lastJoinUser?.rate ?? 0.0,
                        state.detailBean.value?.lastJoinUser != null ? true : false,
                        state.detailBean.value?.lastActivity?.startTime ?? 0,
                        state.detailBean.value?.lastActivity?.endTime ?? 0,
                    ).then((_){
                      logic.doHttpGetCompetitionDetail();
                    });
                  },
                ): Container(width: 68.w,))
              ],
            ),
          ],
        ),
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
