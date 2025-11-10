import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/view/weeklyContest/vote/vote_view.dart';
import 'package:mika/view/weeklyContest/workshop/workshop_view.dart';

import '../../constant/ColorUtil.dart';
import '../../core/constant/Configs.dart';
import '../../core/utils/my_toast_util.dart';
import '../../core/widget/appbar/my_appbar.dart';
import '../../core/widget/gain_rewards/number_bounce_counter.dart';
import '../../main.dart';
import '../../route/Routes.dart';
import 'competition/competition_view.dart';
import 'weekly_contest_main_logic.dart';
import 'weekly_contest_main_state.dart';

/// 主题周赛
class WeeklyContestMainPage extends StatelessWidget {
  WeeklyContestMainPage({Key? key}) : super(key: key);

  final WeeklyContestMainLogic logic = Get.put(WeeklyContestMainLogic());
  final WeeklyContestMainState state = Get.find<WeeklyContestMainLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Obx(() => PageView(
            physics: const NeverScrollableScrollPhysics(),
            controller: state.pageController,
            children: _getPageList(),
          )),
          _buildBottomTab()
        ],
      ),
    );
  }

  /// 底部切换
  Widget _buildBottomTab(){
    return Container(
      margin: EdgeInsets.only(left: 82.w, right: 82.w,bottom: 16.w,),
      child: Obx(() => Row(
        mainAxisAlignment: state.competitionList.length == 1 ? MainAxisAlignment.center : MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            child: Obx(() => Image.asset(
              state.currentIndex.value == 0 ? 'assets/images/vcm_gongfang_y.webp' : 'assets/images/vcm_gongfang_n.webp',
              width: 52.w,
              height: 52.w,
              fit: BoxFit.contain,
            )),
            onTap: (){
              logic.changeTab(0);
            },
          ),
          if(state.competitionList.length > 1) _buildSecondTabButton()
        ],
      )),
    );
  }

  /// 第二个Tab按钮
  Widget _buildSecondTabButton(){
    Widget butWidget = Container();
    if(state.competitionList[1].title == 'join'){
      butWidget = _buildThemeWeeklyButton();
    }else if(state.competitionList[1].title == 'vote'){
      butWidget = _buildPopularVoteButton();
    }
    return butWidget;
  }

  /// 主题周赛按钮
  Widget _buildThemeWeeklyButton(){
    return GestureDetector(
      child: Obx(() => Image.asset(
        state.currentIndex.value == 0 ? 'assets/images/vcm_zhousai_n.webp' : 'assets/images/vcm_zhousai_y.webp',
        width: 52.w,
        height: 52.w,
        fit: BoxFit.contain,
      )),
      onTap: (){
        logic.changeTab(1);
      },
    );
  }

  /// 人气投票按钮
  Widget _buildPopularVoteButton(){
    return GestureDetector(
      child: Obx(() => Image.asset(
        state.currentIndex.value == 0 ? 'assets/images/vcm_toupiao_n.webp' : 'assets/images/vcm_toupiao_y.webp',
        width: 52.w,
        height: 52.w,
        fit: BoxFit.contain,
      )),
      onTap: (){
        logic.changeTab(1);
      },
    );
  }

  /// 获取显示的页面
  List<Widget> _getPageList(){
    List<Widget> pages = [WorkshopPage()];
    if(state.competitionList.length > 1){
      if(state.competitionList[1].title == 'join'){
        pages.add(CompetitionPage());
      }else if(state.competitionList[1].title == 'vote'){
        pages.add(VotePage());
      }
    }
    return pages;
  }

}
