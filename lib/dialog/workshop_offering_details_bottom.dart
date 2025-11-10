import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mika/bean/user_bean.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';
import '../user/user_center.dart';

showWorkshopOfferingDetailsBottom(int startTime, int endTime, String activityName, String img, int popularity, String authorName,String head) {
  Get.bottomSheet(
    isScrollControlled: true,
    enableDrag: false,
    WorkshopOfferingDetailsBottom(startTime,endTime,activityName,img, popularity, authorName,head),
  );
}

/// 周赛-作品详情
class WorkshopOfferingDetailsBottom extends StatefulWidget {

  /// 开始时间
  int startTime;

  /// 结束时间
  int endTime;

  /// 活动名称
  String activityName;

  /// 图片
  String img;

  /// 人气值
  int popularity;

  /// 作者名字
  String authorName;

  /// 作者头像
  String head;

  WorkshopOfferingDetailsBottom(this.startTime, this.endTime, this.activityName, this.img, this.popularity, this.authorName,this.head);

  @override
  State<StatefulWidget> createState() {
    return _WorkshopOfferingDetailsBottomState();
  }
}

class _WorkshopOfferingDetailsBottomState extends State<WorkshopOfferingDetailsBottom> {

  final userCenter = Get.find<UserManager>();

  // 日期时间格式
  final formatter = DateFormat('yyyy/MM/dd');

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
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
                        widget.activityName,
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
                        width: 276.w,
                        height: 466.w,
                        decoration: const BoxDecoration(
                          color: ColorUtil.color_FFE5AC,
                          borderRadius:
                          BorderRadius.all(Radius.circular(20)),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 249.w,
                              height: 446.w,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                BorderRadius.all(Radius.circular(14)),
                              ),
                              alignment: Alignment.center,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(14.w),
                                child: widget.img != '' ? Image.network(
                                    width: 249.w,
                                    widget.img,
                                    fit: BoxFit.fill) : SizedBox(),
                              ),
                            )
                          ],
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
                        child: Row(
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
                              margin: EdgeInsets.only(right: 13.w),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(14.w),
                                child: Image.network(
                                  widget.head != '' ? widget.head : userCenter.user?.head ?? '',
                                  width: 90.w,
                                  height: 90.w,
                                  fit: BoxFit.cover,
                                  errorBuilder: (ctx, error, ss) {
                                    return Image.asset(
                                      widget.head != '' ? userCenter.user?.defaultHead() ?? assetPath("default_head_1.png") : assetPath("default_head_1.png"),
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
                                Text(
                                  '设计师：${widget.authorName == '' ? userCenter.user?.name ?? '' : widget.authorName}',
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: ColorUtil.color_7C565B,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    color: ColorUtil.color_FFEFDE,
                                    borderRadius: const BorderRadius.all(Radius.circular(30)),
                                    border: Border.all(
                                        color: ColorUtil.color_F0D3A3,
                                        width: 1.w
                                    ),
                                  ),
                                  margin: EdgeInsets.only(top: 10.w),
                                  padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 3.w, bottom: 3.w),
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
                                        '人气值：${widget.popularity}',
                                        style: TextStyle(
                                          fontSize: 11.sp,
                                          color: ColorUtil.color_846065,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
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
  List<Widget> _buildRewardItemList() {
    return List.generate(3, (index) {
      return _buildRewardItem(index);
    });
  }

  /// 奖励Item
  Widget _buildRewardItem(int index) {
    return Container(
      width: 62.w,
      height: 62.w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.w),
      ),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: 6.w,
            child: Image.asset(
              'assets/images/fish_store_img1.webp',
              width: 30.w,
              height: 30.w,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            bottom: 6.w,
            child: Text(
              'x111',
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
