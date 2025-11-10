import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/dialog/workshop_offering_details_bottom.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';
import '../bean/competition_entry_bean.dart';
import '../core/utils/my_toast_util.dart';
import '../net/api.dart';
import '../user/user_center.dart';

showCompetitionCreationBottom(int startTime, int endTime, String activityName) {
  Get.bottomSheet(
    isScrollControlled: true,
    enableDrag: false,
    CompetitionCreationBottom(startTime,endTime,activityName),
  );
}

/// 周赛-作品
class CompetitionCreationBottom extends StatefulWidget {

  /// 开始时间
  int startTime;

  /// 结束时间
  int endTime;

  /// 活动名称
  String activityName;

  CompetitionCreationBottom(this.startTime, this.endTime, this.activityName);

  @override
  State<StatefulWidget> createState() {
    return _CompetitionCreationBottomState();
  }
}

class _CompetitionCreationBottomState extends State<CompetitionCreationBottom> {

  final userCenter = Get.find<UserManager>();

  /// 当前tab下标
  var currentIndex = 0;

  /// 我的参赛数据
  List<CompetitionEntryItem> myJoinActivityList = [];
  /// 我的参赛总页数
  var myJoinActivityTotalPage = 0;
  /// 我的参赛当前页码
  var myJoinActivityPage = 1;
  /// 我的参赛每页条数
  var myJoinActivityPageSize = 6;

  /// 历史人气数据
  List<CompetitionEntryItem> firstPlaceList = [];
  /// 历史人气参赛总页数
  var firstPlaceTotalPage = 0;
  /// 历史人气参赛当前页码
  var firstPlacePage = 1;
  /// 历史人气参赛每页条数
  var firstPlacePageSize = 6;

  @override
  void initState() {
    super.initState();
    doHttpListMyJoinActivities(true);
    doHttpListChampions(true);
  }

  @override
  void dispose() {
    super.dispose();
  }

  /// 我的参赛
  doHttpListMyJoinActivities(bool isFirst) {
    Api.post((client) {
      return client.listMyJoinActivities(myJoinActivityPage,myJoinActivityPageSize);
    }).then((result) async {
      if(result!.items != null && result.items!.isNotEmpty) {
        setState(() {
          if (isFirst) {
            myJoinActivityTotalPage = result?.total ?? 0;
            if (myJoinActivityTotalPage > myJoinActivityPageSize) {
              myJoinActivityTotalPage =
                  (myJoinActivityTotalPage / myJoinActivityPageSize).ceil();
            } else {
              myJoinActivityTotalPage = 1;
            }
          }

          if (myJoinActivityPage == 1) {
            myJoinActivityList = result?.items ?? [];
          } else {
            if (result!.items!.isNotEmpty) {
              myJoinActivityList = result.items ?? [];
            }
          }
        });
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        print("我的参数-----${e.toString()}");
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 历史人气王
  doHttpListChampions(bool isFirst) {
    Api.post((client) {
      return client.listChampions(firstPlacePage,firstPlacePageSize);
    }).then((result) async {
      if(result!.items != null && result.items!.isNotEmpty){
        setState(() {
          if (isFirst) {
            firstPlaceTotalPage = result?.total ?? 0;
            if (firstPlaceTotalPage > firstPlacePageSize) {
              firstPlaceTotalPage = (firstPlaceTotalPage / firstPlacePageSize).ceil();
            } else {
              firstPlaceTotalPage = 1;
            }
          }

          if (firstPlacePage == 1) {
            firstPlaceList = result?.items ?? [];
          } else {
            if (result!.items!.isNotEmpty) {
              firstPlaceList = result.items ?? [];
            }
          }
        });
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 我的参赛上一页
  myJoinActivityPreviousPage() {
    if(myJoinActivityPage > 1){
      setState(() {
        myJoinActivityPage -= 1;
      });
      doHttpListMyJoinActivities(false);
    }
  }

  /// 我的参赛下一页
  myJoinActivityNextPage() {
    if(myJoinActivityPage < myJoinActivityTotalPage){
      setState(() {
        myJoinActivityPage += 1;
      });
      doHttpListMyJoinActivities(false);
    }
  }

  /// 历史人气王参赛上一页
  previousPage() {
    if(firstPlacePage > 1){
      setState(() {
        firstPlacePage -= 1;
      });
      doHttpListMyJoinActivities(false);
    }
  }

  /// 历史人气王参赛下一页
  nextPage() {
    if(firstPlacePage < firstPlaceTotalPage){
      setState(() {
        firstPlacePage += 1;
      });
      doHttpListMyJoinActivities(false);
    }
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
                _buildTabBar(),
                Container(
                  width: double.infinity,
                  color: Colors.white,
                  child: Column(
                    children: [
                      currentIndex == 0 ? _buildData() : _buildMyData(),
                      (currentIndex == 0 &&
                          firstPlaceTotalPage > firstPlacePageSize) ||
                          (currentIndex == 1 &&
                              myJoinActivityTotalPage > myJoinActivityPageSize) ? _buildTurnPage() : Container(height: 60.w,)
                    ],
                  ),
                ),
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

  /// 顶部切换
  Widget _buildTabBar() {
    return Container(
      width: 375.w,
      height: 149.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image:
          AssetImage('assets/images/vote_bottom_top_img1.webp'),
          fit: BoxFit.fill,
        ),
      ),
      alignment: Alignment.topCenter,
      child: Container(
        margin: EdgeInsets.only(top: 50.w, left: 80.w, right: 80.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              child: Container(
                width: 100.w,
                padding: EdgeInsets.only(top: 20.w),
                child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Visibility(
                        visible: currentIndex == 0,
                        child: Image.asset(
                            width: 62.w,
                            height: 12.w,
                            fit: BoxFit.fill,
                            assetPath("competition_creation_bottom_zsq.webp")
                        ),
                      ),
                      Text(
                        '往期人气王',
                        style: TextStyle(
                            fontSize: currentIndex == 0 ? 18.sp : 14.sp,
                            color: currentIndex == 0 ? ColorUtil.color_7C565B : ColorUtil.color_507C565B,
                            fontWeight: FontWeight.w700,
                            fontFamily: currentIndex == 0 ? FontFamily.jnbbhFont :FontFamily.jcytFont
                        ),
                      )
                    ]
                ),
              ),
              onTap: (){
                setState(() {
                  currentIndex = 0;
                });
              },
            ),
            GestureDetector(
              child: Container(
                width: 100.w,
                padding: EdgeInsets.only(top: 20.w),
                child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Visibility(
                        visible: currentIndex == 1,
                        child: Image.asset(
                            width: 62.w,
                            height: 12.w,
                            fit: BoxFit.fill,
                            assetPath("competition_creation_bottom_zsq.webp")
                        ),
                      ),
                      Text(
                        '我的作品',
                        style: TextStyle(
                            fontSize: currentIndex == 0 ? 14.sp : 18.sp,
                            color: currentIndex == 0 ? ColorUtil.color_507C565B : ColorUtil.color_7C565B,
                            fontWeight: FontWeight.w700,
                            fontFamily: currentIndex == 0 ? FontFamily.jcytFont : FontFamily.jnbbhFont
                        ),
                      )
                    ]
                ),
              ),
              onTap: (){
                setState(() {
                  currentIndex = 1;
                });
              },
            )
          ],
        ),
      ),
    );
  }

  /// 往期人气王数据
  Widget _buildData() {
    return SizedBox(
      height: 415.w,
      child: firstPlaceList.isNotEmpty
          ? GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.only(left: 12.w, right: 12.w),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 18,
          crossAxisSpacing: 12,
          childAspectRatio: 0.55,
        ),
        itemCount: firstPlaceList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            child: Container(
              decoration: BoxDecoration(
                color: ColorUtil.color_FFE5AC,
                borderRadius: BorderRadius.circular(14.w),
              ),
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Positioned(
                    top: 5.w,
                    child: Container(
                      width: 100.w,
                      height: 172.w,
                      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(11.w),
                        image: DecorationImage(
                          image: NetworkImage('${firstPlaceList[index].img}'),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 5.w,
                    child: Text(
                      'By：${firstPlaceList[index].userName ?? ''}',
                      style: TextStyle(
                          fontSize: 9.sp,
                          color: ColorUtil.color_7C565B,
                          fontFamily: FontFamily.jcytFont,
                          fontWeight: FontWeight.w700
                      ),
                    ),
                  ),
                  Positioned(
                    top: -4.w,
                    child: Container(
                      width: 89.w,
                      height: 26.w,
                      padding: EdgeInsets.only(bottom: 1.w),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/competition_creation_bottom_item_bg.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${firstPlaceList[index].activityName}',
                        style: TextStyle(
                            fontSize: 9.sp,
                            color: ColorUtil.color_7C565B,
                            fontFamily: FontFamily.jcytFont,
                            fontWeight: FontWeight.w700
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            onTap: (){
              showWorkshopOfferingDetailsBottom(
                  widget.startTime,
                  widget.endTime,
                  firstPlaceList[index].activityName ?? '',
                  firstPlaceList[index].img ?? '',
                  firstPlaceList[index].voteCount ?? 0,
                  firstPlaceList[index].userName ?? '',
                  firstPlaceList[index].head ?? ''
              );
            },
          );
        },
      )
          : Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/competition_creation_bottom_null_img.webp',
              width: 214.w,
              height: 153.w,
              fit: BoxFit.fill,
            ),
            SizedBox(height: 38.w,),
            Text(
              '什么也没有捏TVT',
              style: TextStyle(
                  fontSize: 14.sp,
                  color: ColorUtil.color_846065,
                  fontWeight: FontWeight.w700
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 我的作品数据
  Widget _buildMyData() {
    return SizedBox(
      height: 415.w,
      child: myJoinActivityList.isNotEmpty
          ? GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.only(left: 12.w, right: 12.w),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 18,
          crossAxisSpacing: 12,
          childAspectRatio: 0.55,
        ),
        itemCount: myJoinActivityList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            child: Container(
              decoration: BoxDecoration(
                color: ColorUtil.color_FFE5AC,
                borderRadius: BorderRadius.circular(14.w),
              ),
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Positioned(
                    top: 5.w,
                    child: Container(
                      width: 100.w,
                      height: 172.w,
                      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(11.w),
                        image: DecorationImage(
                          image: NetworkImage('${myJoinActivityList[index].img}'),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 5.w,
                    child: Text(
                      'By：${userCenter.user?.name}',
                      style: TextStyle(
                          fontSize: 9.sp,
                          color: ColorUtil.color_7C565B,
                          fontFamily: FontFamily.jcytFont,
                          fontWeight: FontWeight.w700
                      ),
                    ),
                  ),
                  Positioned(
                    top: -4.w,
                    child: Container(
                      width: 89.w,
                      height: 26.w,
                      padding: EdgeInsets.only(bottom: 1.w),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/competition_creation_bottom_item_bg.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${myJoinActivityList[index].activityName}',
                        style: TextStyle(
                            fontSize: 9.sp,
                            color: ColorUtil.color_7C565B,
                            fontFamily: FontFamily.jcytFont,
                            fontWeight: FontWeight.w700
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            onTap: (){
              showWorkshopOfferingDetailsBottom(
                  widget.startTime,
                  widget.endTime,
                  myJoinActivityList[index].activityName ?? '',
                  myJoinActivityList[index].img ?? '',
                  myJoinActivityList[index].voteCount ?? 0,
                  '',
                  ''
              );
            },
          );
        },
      )
          : Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/competition_creation_bottom_null_img.webp',
                  width: 214.w,
                  height: 153.w,
                  fit: BoxFit.fill,
                ),
                SizedBox(height: 38.w,),
                Text(
                  '什么也没有捏TVT',
                  style: TextStyle(
                      fontSize: 14.sp,
                      color: ColorUtil.color_846065,
                    fontWeight: FontWeight.w700
                  ),
                ),
              ],
            ),
          ),
    );
  }

  /// 分页
  Widget _buildTurnPage(){
    return Container(
      width: double.infinity,
      height: 60.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          firstPlacePage > 1 ||
              myJoinActivityPage > 1 ? GestureDetector(
            child: Container(
              height: 60.w,
              padding: EdgeInsets.only(left: 12.w, right: 12.w),
              color: Colors.transparent,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/illustrated_guide_dialog_left.webp',
                    width: 13.w,
                    height: 17.w,
                    fit: BoxFit.fill,
                  )
                ],
              ),
            ),
            onTap: (){
              if (currentIndex == 0) {
                previousPage();
              } else {
                myJoinActivityPreviousPage();
              }
            },
          ) : SizedBox(
            height: 60.w,
            width: 60.w,
          ),

          Text(
            currentIndex == 0
                ? "$firstPlacePage/$firstPlaceTotalPage"
                : "$myJoinActivityPage/$myJoinActivityTotalPage",
            style: TextStyle(
                fontSize: 14.sp,
                color: ColorUtil.color_A79063
            ),
          ),

          (currentIndex == 0 &&
              firstPlacePage <
                  firstPlaceTotalPage) ||
              (currentIndex == 1 &&
                  myJoinActivityPage <
                      myJoinActivityTotalPage) ? GestureDetector(
            child: Container(
                height: 60.w,
              width: 60.w,
              color: Colors.transparent,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/illustrated_guide_dialog_right.webp',
                    width: 13.w,
                    height: 17.w,
                    fit: BoxFit.fill,
                  )
                ],
              )
            ),
            onTap: (){
              if (currentIndex == 0) {
                nextPage();
              } else {
                myJoinActivityNextPage();
              }
            },
          ) : SizedBox(
            height: 60.w,
            width: 60.w,
          ),
        ],
      ),
    );
  }
}
