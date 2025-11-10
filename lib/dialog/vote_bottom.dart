import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';
import '../bean/list_work_bean.dart';
import '../bean/vote_bean.dart';
import '../bean/vote_detail_bean.dart';
import '../core/utils/my_toast_util.dart';
import '../net/api.dart';
import '../user/user_center.dart';
import '../utils/Analytics.dart';

Future<dynamic> showVoteBottom(int activityId, String activityName, int todayVoteCount, int todayVoteLimitCount) {
  return Get.bottomSheet(
    isScrollControlled: true,
    enableDrag: false,
    VoteBottom(activityId, activityName, todayVoteCount, todayVoteLimitCount),
  );
}

/// 人气投票
class VoteBottom extends StatefulWidget {

  /// 活动ID
  int activityId;

  /// 活动名称
  String activityName;

  /// 今日投票次数
  int todayVoteCount;

  /// 今日投票限制
  int todayVoteLimitCount;

  VoteBottom(this.activityId, this.activityName, this.todayVoteCount, this.todayVoteLimitCount);

  @override
  State<StatefulWidget> createState() {
    return _VoteBottomState();
  }
}

class _VoteBottomState extends State<VoteBottom> with SingleTickerProviderStateMixin{

  /// 今日投票次数
  int todayVoteCount = 0;

  /// 作品信息
  List<ListWorkItem> items = [];

  /// 投票返回数据
  Vote_user? voteUserBean;

  /// 是否显示作品作者信息
  bool showAuthorInfo = false;

  /// 作品作者信息动画控制器
  late AnimationController _animationController;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    todayVoteCount = widget.todayVoteCount;

    // 初始化动画控制器
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..addStatusListener((status){
      if (status == AnimationStatus.completed) {
        doHttpListWorks();
      }
    });

    // 创建透明度动画
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );

    doHttpListWorks();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  /// 获取作品信息
  doHttpListWorks() {
    Api.post((client) {
      return client.listWorks(widget.activityId);
    }).then((result) async {
      setState(() {
        showAuthorInfo = false;
        items = result?.items ?? [];
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 投票
  doHttpVote(int workId) {
    if(widget.todayVoteCount >= widget.todayVoteLimitCount){
      MyToastUtil.showFormalToast('明天再来投票吧');
      return ;
    }

    Api.post((client) {
      return client.vote(workId);
    }).then((result) async {
      ssReportSSEEvent("vote_suc",
          parameters: {"subject_name": widget.activityName});

      setState(() {
        voteUserBean = result;
        todayVoteCount += 1;
        showAuthorInfo = true;
      });

      _animationController.forward(from: 0.0);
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
              Get.back(result: voteUserBean);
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
                  padding: EdgeInsets.only(bottom: 18.w),
                  child: Text(
                    widget.activityName,
                    style: TextStyle(
                        fontSize: 22.sp,
                        color: ColorUtil.color_7C565B,
                        fontWeight: FontWeight.w700,
                        fontFamily: FontFamily.jnbbhFont),
                  ),
                ),
                Container(
                  width: double.infinity,
                  color: Colors.white,
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 20.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 162.w,
                              height: 280.w,
                              decoration: const BoxDecoration(
                                color: ColorUtil.color_FFE5AC,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(20)),
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 152.w,
                                        height: 270.w,
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                          BorderRadius.all(Radius.circular(14)),
                                        ),
                                        alignment: Alignment.center,
                                        child: items.isNotEmpty ? ClipRRect(
                                          borderRadius: BorderRadius.all(Radius.circular(14.w)),
                                          child: Image.network(
                                              '${items[0].img}',
                                              width: 152.w,
                                              fit: BoxFit.fill),
                                        ) : Container(),
                                      )
                                    ],
                                  ),
                                  AnimatedOpacity(
                                    opacity: showAuthorInfo || todayVoteCount == 10 ? 1.0 : 0.0,
                                    duration: const Duration(milliseconds: 800),
                                    curve: Curves.easeInOut,
                                    child: Image.asset(
                                      'assets/images/vote_bottom_img.webp',
                                      width: 137.w,
                                      height: 290.w,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Positioned(
                                    top: 2.w,
                                    child: AnimatedOpacity(
                                      opacity: showAuthorInfo || todayVoteCount == 10 ? 1.0 : 0.0,
                                      duration: const Duration(milliseconds: 800),
                                      curve: Curves.easeInOut,
                                      child: Row(
                                        children: [
                                          Image.asset(
                                            'assets/images/workshop_offering_details_bottom_huomiao.webp',
                                            width: 10.w,
                                            height: 12.w,
                                            fit: BoxFit.fill,
                                          ),
                                          SizedBox(width: 6.w,),
                                          Text(
                                            items.isNotEmpty ? '人气值：${items[0].voteCount}' : '',
                                            style: TextStyle(
                                              fontSize: 9.sp,
                                              color: ColorUtil.color_846065,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 2.w,
                                    child: AnimatedOpacity(
                                      opacity: showAuthorInfo || todayVoteCount == 10 ? 1.0 : 0.0,
                                      duration: const Duration(milliseconds: 800),
                                      curve: Curves.easeInOut,
                                      child: Text(
                                        items.isNotEmpty ? 'By：${items[0].userName}' : '',
                                        style: TextStyle(
                                          fontSize: 10.sp,
                                          color: ColorUtil.color_846065,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Container(
                              width: 162.w,
                              height: 280.w,
                              decoration: const BoxDecoration(
                                color: ColorUtil.color_FFE5AC,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(20)),
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 152.w,
                                        height: 270.w,
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                          BorderRadius.all(Radius.circular(14)),
                                        ),
                                        alignment: Alignment.center,
                                        child: items.isNotEmpty ? ClipRRect(
                                          borderRadius: BorderRadius.all(Radius.circular(14.w)),
                                          child: Image.network(
                                              '${items[1].img}',
                                              width: 152.w,
                                              fit: BoxFit.fill),
                                        ) : Container(),
                                      )
                                    ],
                                  ),
                                  AnimatedOpacity(
                                    opacity: showAuthorInfo || todayVoteCount == 10 ? 1.0 : 0.0,
                                    duration: const Duration(milliseconds: 800),
                                    curve: Curves.easeInOut,
                                    child: Image.asset(
                                      'assets/images/vote_bottom_img.webp',
                                      width: 137.w,
                                      height: 290.w,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Positioned(
                                    top: 2.w,
                                    child: AnimatedOpacity(
                                      opacity: showAuthorInfo || todayVoteCount == 10 ? 1.0 : 0.0,
                                      duration: const Duration(milliseconds: 800),
                                      curve: Curves.easeInOut,
                                      child: Row(
                                        children: [
                                          Image.asset(
                                            'assets/images/workshop_offering_details_bottom_huomiao.webp',
                                            width: 10.w,
                                            height: 12.w,
                                            fit: BoxFit.fill,
                                          ),
                                          SizedBox(width: 6.w,),
                                          Text(
                                            items.isNotEmpty ? '人气值：${items[1].voteCount}' : '',
                                            style: TextStyle(
                                              fontSize: 9.sp,
                                              color: ColorUtil.color_846065,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 2.w,
                                    child: AnimatedOpacity(
                                      opacity: showAuthorInfo || todayVoteCount == 10 ? 1.0 : 0.0,
                                      duration: const Duration(milliseconds: 800),
                                      curve: Curves.easeInOut,
                                      child: Text(
                                        items.isNotEmpty ? 'By：${items[1].userName}' : '',
                                        style: TextStyle(
                                          fontSize: 10.sp,
                                          color: ColorUtil.color_846065,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 45.w, right: 45.w, bottom: 20.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              child: Container(
                                width: 101.w,
                                height: 44.w,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        todayVoteCount < widget.todayVoteLimitCount
                                            ? 'assets/images/vote_bottom_tp.webp'
                                            : 'assets/images/vote_bottom_tp_n.webp'),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      'assets/images/vote_bottom_tp_img.webp',
                                      width: 22.w,
                                      height: 22.w,
                                      fit: BoxFit.fill,
                                    ),
                                    SizedBox(width: 4.w,),
                                    Text(
                                      '投票',
                                      style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w700,
                                          fontFamily: FontFamily.jcytFont,
                                          color: ColorUtil.color_7C565B
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              onTap: (){
                                doHttpVote(items[0].id ?? 0);
                              },
                            ),
                            Column(
                              children: [
                                SizedBox(height: 2.w,),
                                Text(
                                  '投票次数',
                                  style: TextStyle(
                                      fontSize: 12.sp,
                                      color: ColorUtil.color_7C565B,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: "jnbbhFont"
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      '(',
                                      style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_DDCBC4,
                                          fontFamily: "jcytFont"
                                      ),
                                    ),
                                    Text(
                                      '$todayVoteCount',
                                      style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_CB8004,
                                          fontFamily: "jcytFont"
                                      ),
                                    ),
                                    Text(
                                      '/${widget.todayVoteLimitCount})',
                                      style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_DDCBC4,
                                          fontFamily: "jcytFont"
                                      ),
                                    )
                                  ],
                                )
                              ],
                            ),
                            GestureDetector(
                              child: Container(
                                width: 101.w,
                                height: 44.w,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        todayVoteCount < widget.todayVoteLimitCount
                                            ? 'assets/images/vote_bottom_tp.webp'
                                            : 'assets/images/vote_bottom_tp_n.webp'),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      'assets/images/vote_bottom_tp_img.webp',
                                      width: 22.w,
                                      height: 22.w,
                                      fit: BoxFit.fill,
                                    ),
                                    SizedBox(width: 4.w,),
                                    Text(
                                      '投票',
                                      style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w700,
                                          fontFamily: FontFamily.jcytFont,
                                          color: ColorUtil.color_7C565B
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              onTap: (){
                                doHttpVote(items[1].id ?? 0);
                              },
                            )
                          ],
                        ),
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
                    Get.back(result: voteUserBean);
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
}
