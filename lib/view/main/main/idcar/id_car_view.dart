import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/dialog/id_car_up_dialog.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/user/user_center.dart';

import '../../../../core/utils/date_util.dart';
import '../../../../main.dart';
import '../../../../utils/utils.dart';
import 'id_car_logic.dart';
import 'id_car_state.dart';

/// 身份证
class IdCarPage extends StatelessWidget {
  IdCarPage({Key? key}) : super(key: key);

  final IdCarLogic logic = Get.put(IdCarLogic());
  final IdCarState state = Get.find<IdCarLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.topCenter,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/gird_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if (notification is ScrollUpdateNotification) {
                  logic.updateScrollOffset(notification.metrics.pixels);
                }
                return false;
              },
              child: SingleChildScrollView(
                child: Obx(() => state.levelUpBean.value == null
                    ? Container()
                    : Column(
                        children: [_buildIdCarInfo(), _buildGrowUpToStory()],
                      )),
              ),
            ),
            Obx(() => Opacity(
                  opacity: (state.scrollOffset.value / 100).clamp(0.0, 1.0),
                  child: Container(
                    padding: EdgeInsets.only(top: state.statusBarHeight.value),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/gird_bg.webp'),
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: SizedBox(
                            width: 100.w,
                            height: 44.w,
                          ),
                        ),
                        Container(
                          height: 44.w,
                        ),
                        SizedBox(
                          width: 100.w,
                          height: 44.w,
                        ),
                      ],
                    ),
                  ),
                )),
            Container(
              padding: EdgeInsets.only(top: state.statusBarHeight.value),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      width: 100.w,
                      height: 44.w,
                      color: Colors.transparent,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 18, right: 18),
                      child: Image.asset(
                        'assets/images/appbar_back.png',
                      ),
                    ),
                  ),
                  Container(
                    height: 44.w,
                    alignment: Alignment.center,
                    child: Obx(() => Opacity(
                          opacity:
                              (state.scrollOffset.value / 100).clamp(0.0, 1.0),
                          child: Text(
                            "Mika公民户籍证",
                            style: TextStyle(
                              fontSize: 17.sp,
                              fontWeight: FontWeight.w600,
                              color: ColorUtil.color_54342F,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        )),
                  ),
                  SizedBox(
                    width: 100.w,
                    height: 44.w,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 身份证信息
  Widget _buildIdCarInfo() {
    return Container(
      width: 330.w,
      height: 610.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/idcar1.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Stack(
        children: [
          Column(
            children: [
              SizedBox(
                height: 108.w,
              ),
              Text(
                'Mika公民户籍证',
                style: TextStyle(
                    fontSize: 18.sp,
                    color: ColorUtil.color_7C565B,
                    fontWeight: FontWeight.w700),
              ),
              Container(
                margin: EdgeInsets.only(left: 20, top: 36.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        _buildInfoItem(
                            "姓名",
                            globalStoreData.mikaNickName.value == '-'
                                ? 'Mika'
                                : globalStoreData.mikaNickName.value),
                        SizedBox(
                          height: 14.w,
                        ),
                        _buildInfoItem(
                            "生日",
                            logic.userCenter.rxUser.value?.mika?.hatch_time
                                    ?.substring(0, 10) ??
                                ""),
                        SizedBox(
                          height: 14.w,
                        ),
                        _buildInfoItem(
                            "星座",
                            DateUtil.setConstellation(logic.userCenter.rxUser
                                    .value?.mika?.hatch_time ??
                                "")),
                        SizedBox(
                          height: 14.w,
                        ),
                        _buildInfoItem("身高", logic.getHeight())
                      ],
                    ),
                    _buildPet(),
                  ],
                ),
              ),
              _buildIdCarNum(),
              _buildGuardian(),
              _buildGuardianName(),
              _buildGuardianHeadToProgress()
            ],
          ),
          Positioned(
            top: 100.w,
            right: 1,
            child: GestureDetector(
              child: Container(
                  width: 70.w,
                  height: 32.w,
                  color: Colors.transparent,
                  alignment: Alignment.centerRight,
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/id_car_up.png',
                        width: 32.w,
                        height: 32.w,
                        fit: BoxFit.cover,
                      )
                    ],
                  )),
              onTap: () {
                showIdCarUpDialog(
                        globalStoreData.myNickName.value,
                        globalStoreData.otherNickName.value,
                        globalStoreData.mikaNickName.value)
                    .then((value) {
                  logic.userCenter.doHttpGetListUserMika();
                  logic.userCenter.updateUserinfo();
                  /* MessageManager.syncStatusMessage(
                    MessageManager.MESSAGE_MODIFY_NICK_NAME,
                  );*/
                });
              },
            ),
          )
        ],
      ),
    );
  }

  /// 基本信息item
  Widget _buildInfoItem(String key, String value) {
    return Row(
      children: [
        Text(
          '$key：',
          style: TextStyle(
              fontSize: 13.sp,
              color: ColorUtil.color_7C565B,
              fontWeight: FontWeight.w700),
        ),
        Container(
          width: 115.w,
          height: 18.w,
          margin: const EdgeInsets.only(left: 8),
          padding: const EdgeInsets.only(left: 8, right: 8),
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/idcar2.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.sp,
              color: ColorUtil.color_7D565B,
            ),
          ),
        )
      ],
    );
  }

  /// mika宠物
  Widget _buildPet() {
    return GestureDetector(
      child: Container(
        margin: const EdgeInsets.only(right: 24),
        width: 110.w,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 94.w,
              height: 106.w,
              margin: const EdgeInsets.only(bottom: 24),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/idcar3.png'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                children: [
                  // 顶部进度条
                  Container(
                      width: 72.w,
                      height: 11.w,
                      alignment: Alignment.centerLeft,
                      margin:
                          const EdgeInsets.only(left: 10, right: 10, top: 8),
                      padding: const EdgeInsets.only(
                          left: 1.4, right: 1.4, top: 1.4, bottom: 3.4),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/idcar6.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: FractionallySizedBox(
                        widthFactor: (state.yokeProgress.value).clamp(0.0, 1.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.asset(
                            'assets/images/idcar7.png',
                            width: 69.w,
                            height: 6.4.w,
                            fit: BoxFit.cover,
                          ),
                        ),
                      )),
                  // 宠物背景
                  Container(
                    width: double.infinity,
                    height: 74.w,
                    margin: const EdgeInsets.only(left: 10, right: 10, top: 2),
                    decoration: const BoxDecoration(
                      color: ColorUtil.color_FFF7E6,
                      borderRadius: BorderRadius.all(Radius.circular(6)),
                    ),
                    child: Image.asset(
                      logic.getMikaImg(),
                      width: 75.w,
                      height: 75.w,
                      fit: BoxFit.cover,
                    ),
                  )
                ],
              ),
            ),

            // 悬浮成长阶段说明
            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: Container(
                height: 34.w,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/idcar4.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      logic.getStage(),
                      style: TextStyle(fontSize: 12.sp, color: Colors.white),
                    ),
                    SizedBox(
                      width: 4.w,
                    ),
                    Image.asset(
                      'assets/images/idcar5.png',
                      width: 10.w,
                      height: 10.w,
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
      onTap: () {
        if (logic.getStage() != "青年期") {
          logic.onShowIdCarDialog();
        }
      },
    );
  }

  /// 身份证号布局
  Widget _buildIdCarNum() {
    return Container(
      margin: const EdgeInsets.only(left: 20, top: 12),
      child: Row(
        children: [
          Text(
            '公民身份证号：',
            style: TextStyle(
                fontSize: 13.sp,
                color: ColorUtil.color_7C565B,
                fontWeight: FontWeight.w700),
          ),
          Container(
            width: 176.w,
            height: 18.w,
            margin: const EdgeInsets.only(left: 8),
            padding: const EdgeInsets.only(left: 8, right: 8),
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/idcar2.png'),
                fit: BoxFit.fill,
              ),
            ),
            child: Text(
              "${logic.userCenter.rxUser.value?.mika?.mika_no}",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.sp,
                color: ColorUtil.color_7D565B,
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 户主文案
  Widget _buildGuardian() {
    return Container(
      alignment: Alignment.centerLeft,
      margin: EdgeInsets.only(left: 20, top: 28.h),
      child: Text(
        '户主（监护人）：',
        style: TextStyle(
            fontSize: 14.sp,
            color: ColorUtil.color_7C565B,
            fontWeight: FontWeight.w700),
      ),
    );
  }

  /// 户主名称和爱称布局
  Widget _buildGuardianName() {
    return Container(
      margin: const EdgeInsets.only(left: 20, top: 14, right: 22),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '姓名：',
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorUtil.color_7C565B,
                        fontWeight: FontWeight.w700),
                  ),
                  SizedBox(
                    height: 6.w,
                  ),
                  Container(
                    width: 120.w,
                    constraints: BoxConstraints(
                      minWidth: 84.w,
                      maxWidth: 120.w, // 最大宽度
                    ),
                    padding: const EdgeInsets.only(left: 6, right: 6),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/idcar2.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Text(
                      '${logic.userCenter.rxUser.value?.name}',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: ColorUtil.color_7D565B,
                      ),
                    ),
                  )
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '姓名：',
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorUtil.color_7C565B,
                        fontWeight: FontWeight.w700),
                  ),
                  SizedBox(
                    height: 6.w,
                  ),
                  Container(
                    width: 120.w,
                    constraints: BoxConstraints(
                      minWidth: 84.w,
                      maxWidth: 120.w, // 最大宽度
                    ),
                    padding: const EdgeInsets.only(right: 6, left: 6),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/idcar2.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Text(
                      '${logic.userCenter.rxUser.value?.other_user?.name}',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: ColorUtil.color_7D565B,
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
          SizedBox(
            height: 12.w,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '爱称：',
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorUtil.color_7C565B,
                        fontWeight: FontWeight.w700),
                  ),
                  SizedBox(
                    height: 6.w,
                  ),
                  Container(
                    width: 120.w,
                    constraints: BoxConstraints(
                      minWidth: 84.w,
                      maxWidth: 120.w, // 最大宽度
                    ),
                    padding: const EdgeInsets.only(left: 6, right: 6),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/idcar2.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Obx(() => Text(
                          globalStoreData.myNickName.value,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: ColorUtil.color_7D565B,
                          ),
                        )),
                  )
                ],
              ),
              SizedBox(
                height: 6.w,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '爱称：',
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorUtil.color_7C565B,
                        fontWeight: FontWeight.w700),
                  ),
                  SizedBox(
                    height: 6.w,
                  ),
                  Container(
                    width: 120.w,
                    constraints: BoxConstraints(
                      minWidth: 84.w,
                      maxWidth: 120.w, // 最大宽度
                    ),
                    padding: const EdgeInsets.only(right: 6, left: 6),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/idcar2.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: Obx(() => Text(
                          globalStoreData.otherNickName.value,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: ColorUtil.color_7D565B,
                          ),
                        )),
                  )
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  /// 户主头像和羁绊值布局
  Widget _buildGuardianHeadToProgress() {
    return GestureDetector(
      child: Container(
        margin: EdgeInsets.only(top: 18.w, left: 13.w, right: 13.w),
        padding: const EdgeInsets.only(bottom: 12),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
                left: 0,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 58.w,
                      height: 58.w,
                      margin: EdgeInsets.all(10.w),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/home_head_bg1.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      padding: const EdgeInsets.all(2),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12.w),
                        child: Image.network(
                          "${logic.userCenter.user?.head}",
                          width: 58.w,
                          height: 58.w,
                          fit: BoxFit.cover,
                          errorBuilder: (ctx, error, ss) {
                            return Image.asset(
                              logic.userCenter.user?.defaultHead() ??
                                  assetPath("default_head_1.webp"),
                              width: 58.w,
                              height: 58.w,
                              fit: BoxFit.cover,
                            );
                          },
                        ),
                      ),
                    ),
                    if (globalStoreData.mProperty.value?.isVip() == true)
                      Positioned(
                          top: 0.w,
                          left: 2.w,
                          child: Image.asset(
                              width: 25.w,
                              height: 25.w,
                              fit: BoxFit.fill,
                              assetPath("vip_crown_img.webp"))),
                  ],
                )),
            Positioned(
                right: 0,
                child: Stack(
                  children: [
                    Container(
                      width: 58.w,
                      height: 58.w,
                      margin: EdgeInsets.all(10.w),
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/home_head_bg1.webp'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      padding: const EdgeInsets.all(2),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12.w),
                        child: Image.network(
                          '${logic.userCenter.user?.other_user?.head}',
                          width: 58.w,
                          height: 58.w,
                          fit: BoxFit.cover,
                          errorBuilder: (ctx, error, ss) {
                            return Image.asset(
                              logic.userCenter.user?.otherDefaultHead() ??
                                  assetPath("default_head_2.webp"),
                              width: 58.w,
                              height: 58.w,
                              fit: BoxFit.cover,
                            );
                          },
                        ),
                      ),
                    ),
                    Container(
                      color: Colors.red,
                    ),
                    if (globalStoreData.mProperty.value?.isOtherVip() == true)
                      Positioned(
                          top: 0.w,
                          left: 2.w,
                          child: Image.asset(
                              width: 25.w,
                              height: 25.w,
                              fit: BoxFit.fill,
                              assetPath("vip_crown_img.webp"))),
                  ],
                )),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildFettersProgress(),
                SizedBox(
                  height: 8.w,
                ),
                _buildFettersText()
              ],
            ),
          ],
        ),
      ),
      onTap: () {
        showPublicDescribeDialog(Get.context!, '羁绊值越高，爱心离得越近呦');
      },
    );
  }

  /// 羁绊值进度条
  Widget _buildFettersProgress() {
    return Obx(() => Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              width: 150.w,
              height: 40.w,
              alignment: Alignment.bottomCenter,
              child: Container(
                alignment: Alignment.bottomCenter,
                child: Stack(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            // 背景
                            Container(
                              width: 130.w,
                              height: 14.w,
                              decoration: BoxDecoration(
                                color: ColorUtil.color_EFE7D8,
                                borderRadius: BorderRadius.circular(9),
                              ),
                            ),

                            // 对方进度（右侧到左）
                            Container(
                              width: 130.w,
                              height: 14.w,
                              alignment: Alignment.centerRight,
                              child: FractionallySizedBox(
                                widthFactor: state.otherYoke.value,
                                child: Container(
                                  width: 130.w,
                                  height: 14.w,
                                  decoration: BoxDecoration(
                                    color: ColorUtil.color_FFC4D6,
                                    borderRadius: BorderRadius.horizontal(
                                      right: const Radius.circular(9),
                                      left: state.otherYoke.value >= 1
                                          ? const Radius.circular(9)
                                          : Radius.zero,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // 自己进度（左侧到右）
                            Container(
                              width: 130.w,
                              height: 14.w,
                              alignment: Alignment.centerLeft,
                              child: FractionallySizedBox(
                                widthFactor: state.myYoke.value,
                                child: Container(
                                  width: 130.w,
                                  height: 14.w,
                                  decoration: BoxDecoration(
                                    color: ColorUtil.color_FFD86B,
                                    borderRadius: BorderRadius.horizontal(
                                      left: const Radius.circular(9),
                                      right: state.myYoke.value >= 1
                                          ? const Radius.circular(9)
                                          : Radius.zero,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: state.myYoke.value * 129.w,
              child: Column(
                children: [
                  state.myYoke.value.toDouble() == 0.0
                      ? SizedBox(
                          width: 14.w,
                          height: 14.w,
                        )
                      : Image.asset(
                          'assets/images/my_tx1.png',
                          width: 22.w,
                          height: 25.w,
                        ),
                  SizedBox(
                    height: 15.w,
                  )
                ],
              ),
            )
          ],
        ));
  }

  /*Widget _buildFettersProgress() {
    return Obx(() => Container(
      width: 170.w,
      color: Colors.cyan,
      alignment: Alignment.center,
      child: Container(
        width: 140.w,
        color: Colors.blue,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // 背景轨道
            Container(
              width: 120.w,
              height: 14.w,
              margin: const EdgeInsets.only(top: 25),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(9),
              ),
            ),

            // 对方进度（右侧到左）
            Align(
              alignment: Alignment.centerRight,
              child: FractionallySizedBox(
                widthFactor: state.otherYoke.value,
                child: Container(
                  width: 120.w,
                  height: 14.w,
                  margin: const EdgeInsets.only(top: 25),
                  decoration: BoxDecoration(
                    color: ColorUtil.color_FFC4D6,
                    borderRadius: BorderRadius.horizontal(
                      right: const Radius.circular(9),
                      left: state.otherYoke.value >= 1
                          ? const Radius.circular(9)
                          : Radius.zero,
                    ),
                  ),
                ),
              ),
            ),

            // 自己进度（左侧到右）
            Align(
              child: FractionallySizedBox(
                widthFactor: state.myYoke.value,
                child: Container(
                  width: 100.w,
                  height: 14.w,
                  margin: const EdgeInsets.only(top: 25),
                  decoration: BoxDecoration(
                    color: ColorUtil.color_FFD86B,
                    borderRadius: BorderRadius.horizontal(
                      left: const Radius.circular(9),
                      right: state.myYoke.value >= 1
                          ? const Radius.circular(9)
                          : Radius.zero,
                    ),
                  ),
                ),
              ),
            ),

            // 动态定位图标
            Positioned(
              left: state.myYoke.value * 100.w*/ /* - 12.5.w*/ /*, // 微调图标位置
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/my_tx1.png',
                    width: 22.w,
                    height: 25.w,
                  ),
                  SizedBox(
                    height: 15.w,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    ));
  }*/

  /*Widget _buildFettersProgress() {
    return Obx(() => Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          children: [
            SizedBox(
              width: state.myYoke.value * 120.w,
              height: 10.w,
            ),
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(left: 6, right: 6),
              child: Image.asset(
                'assets/images/my_tx1.png',
                fit: BoxFit.cover,
                width: 22.w,
                height: 25.w,
              ),
            )
          ],
        ),
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 120.w,
              height: 14.w,
              decoration: const BoxDecoration(
                color: ColorUtil.color_EFE7D8,
                borderRadius: BorderRadius.all(
                  Radius.circular(9),
                ),
              ),
            ),

            // 对方贡献度
            Container(
                width: 120.w,
                alignment: Alignment.centerRight,
                child: FractionallySizedBox(
                  widthFactor: state.otherYoke.value,
                  child: Container(
                    height: 14.w,
                    decoration: BoxDecoration(
                      color: ColorUtil.color_FFC4D6,
                      borderRadius: BorderRadius.only(
                          topLeft: state.otherYoke.value == 1.0
                              ? const Radius.circular(9)
                              : const Radius.circular(0),
                          bottomLeft: state.otherYoke.value == 1.0
                              ? const Radius.circular(9)
                              : const Radius.circular(0),
                          topRight: const Radius.circular(9),
                          bottomRight: const Radius.circular(9)),
                    ),
                  ),
                )),

            // 自己贡献度
            Container(
                width: 120.w,
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: state.myYoke.value,
                  child: Container(
                    height: 14.w,
                    decoration: BoxDecoration(
                      color: ColorUtil.color_FFD86B,
                      borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(9),
                          bottomLeft: const Radius.circular(9),
                          topRight: state.myYoke.value == 1.0
                              ? const Radius.circular(9)
                              : const Radius.circular(0),
                          bottomRight: state.myYoke.value == 1.0
                              ? const Radius.circular(9)
                              : const Radius.circular(0)),
                    ),
                  ),
                )),
          ],
        )
      ],
    ));
  }*/

  /*Widget _buildFettersProgress() {
    return Obx(() => Stack(
      children: [
        Container(
          width: 120.w,
          height: 14.w,
          margin: EdgeInsets.only(top: state.myYoke.value.toDouble() == 0.0 ? 14.h : 25.h),
          decoration: const BoxDecoration(
            color: ColorUtil.color_EFE7D8,
            borderRadius: BorderRadius.all(
              Radius.circular(9),
            ),
          ),
        ),

        // 对方贡献度
        Container(
            width: 120.w,
            alignment: Alignment.centerRight,
            child: FractionallySizedBox(
              widthFactor: state.otherYoke.value,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(
                    height: state.myYoke.value.toDouble() == 0.0 ? 14.h : 25.w,
                  ),
                  Container(
                    height: 14.w,
                    decoration: BoxDecoration(
                      color: ColorUtil.color_FFC4D6,
                      borderRadius: BorderRadius.only(
                          topLeft: state.otherYoke.value == 1.0 ? const Radius.circular(9) : const Radius.circular(0),
                          bottomLeft: state.otherYoke.value == 1.0 ? const Radius.circular(9) : const Radius.circular(0),
                        topRight: const Radius.circular(9),bottomRight: const Radius.circular(9)
                      ),
                    ),
                  )
                ],
              ),
            )),

        // 自己贡献度
        Container(
            width: 120.w,
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: state.myYoke.value,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  state.myYoke.value.toDouble() == 0.0 ? SizedBox(width: 14.w,height: 14.w,) : Image.asset(
                    'assets/images/my_tx1.png',
                    width: 22.w,
                    height: 25.w,
                  ),
                  Container(
                    height: 14.w,
                    decoration: BoxDecoration(
                      color: ColorUtil.color_FFD86B,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(9),
                          bottomLeft: const Radius.circular(9),
                          topRight: state.myYoke.value == 1.0 ? const Radius.circular(9) : const Radius.circular(0),
                          bottomRight: state.myYoke.value == 1.0 ? const Radius.circular(9) : const Radius.circular(0)
                      ),
                    ),
                  )
                ],
              ),
            ))
      ],
    ));
  }*/

  /// 羁绊值文案
  Widget _buildFettersText() {
    return GestureDetector(
      child: Container(
        padding: EdgeInsets.only(bottom: 12.h),
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Mika羁绊值贡献度',
              style: TextStyle(fontSize: 10.sp, color: ColorUtil.color_7C565B),
            ),
            SizedBox(
              width: 4.w,
            ),
            Image.asset(
              'assets/images/my_gth.webp',
              width: 14.w,
              height: 14.w,
            )
          ],
        ),
      ),
      onTap: () {
        showPublicDescribeDialog(Get.context!, '羁绊值越高，爱心离得越近呦');
      },
    );
  }

  /// 成长足迹、故事
  Widget _buildGrowUpToStory() {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 34, bottom: 20),
          padding: const EdgeInsets.only(top: 84),
          width: 375.w,
          height: 670.w,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/idcar_bom_bg.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: Obx(() => Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  state.tabIndex.value == 0
                      ? _buildGrowUpView()
                      : _buildStoryView(),
                  (state.tabIndex.value == 0 &&
                              state.mikaFootstepTotalNumber.value > 6) ||
                          (state.tabIndex.value == 1 &&
                              state.mikaTalesTotalNumber.value > 6)
                      ? Container(
                          width: double.infinity,
                          height: 50.w,
                          margin: const EdgeInsets.only(
                              left: 50, right: 50, bottom: 60),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              state.mikaFootstepPage.value > 1 ||
                                      state.mikaTalesPage.value > 1
                                  ? GestureDetector(
                                      child: Container(
                                        width: 80.w,
                                        height: 24.w,
                                        color: Colors.transparent,
                                        alignment: Alignment.centerLeft,
                                        child: Image.asset(
                                          'assets/images/idcar_bom_left.png',
                                        ),
                                      ),
                                      onTap: () {
                                        if (state.tabIndex.value == 0) {
                                          logic.footstepPreviousPage();
                                        } else {
                                          logic.talePreviousPage();
                                        }
                                      },
                                    )
                                  : Container(
                                      width: 80.w,
                                      height: 24.w,
                                    ),
                              Text(
                                state.tabIndex.value == 0
                                    ? "${state.mikaFootstepPage.value}/${state.mikaFootstepTotalPage.value}"
                                    : "${state.mikaTalesPage.value}/${state.mikaTalesTotalPage.value}",
                                style: TextStyle(
                                    color: ColorUtil.color_7C565B,
                                    fontSize: 12.sp),
                              ),
                              (state.tabIndex.value == 0 &&
                                          state.mikaFootstepPage.value <
                                              state.mikaFootstepTotalPage
                                                  .value) ||
                                      (state.tabIndex.value == 1 &&
                                          state.mikaTalesPage.value <
                                              state.mikaTalesTotalPage.value)
                                  ? GestureDetector(
                                      child: Container(
                                        width: 80.w,
                                        height: 24.w,
                                        color: Colors.transparent,
                                        alignment: Alignment.centerRight,
                                        child: Image.asset(
                                          'assets/images/idcar_bom_right.png',
                                        ),
                                      ),
                                      onTap: () {
                                        if (state.tabIndex.value == 0) {
                                          logic.footstepNextPage();
                                        } else {
                                          logic.taleNextPage();
                                        }
                                      },
                                    )
                                  : Container(
                                      width: 80.w,
                                      height: 24.w,
                                    )
                            ],
                          ),
                        )
                      : Container(
                          width: double.infinity,
                          height: 30.w,
                          margin: EdgeInsets.only(
                              top: 10, left: 50, right: 50, bottom: 60.h),
                        )
                ],
              )),
        ),
        Positioned(
          top: 10,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(() => GestureDetector(
                    child: Container(
                      width: 110.w,
                      height: 50.w,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(state.tabIndex.value == 0
                              ? 'assets/images/mail_tab_y.png'
                              : 'assets/images/mail_tab_n.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          Positioned(
                            top: 8,
                            child: Text(
                              '成长足迹',
                              style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                  color: state.tabIndex.value == 0
                                      ? ColorUtil.color_7C565B
                                      : ColorUtil.color_607C565B),
                            ),
                          ),
                          Visibility(
                            visible:
                                globalStoreData.unreadFootstepNum.value > 0,
                            child: Container(
                              margin: const EdgeInsets.only(left: 85, top: 8),
                              child: Image.asset(
                                'assets/images/mail_img_3.png',
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    onTap: () {
                      logic.onCheckTab(0);
                    },
                  )),
              SizedBox(
                width: 20.w,
              ),
              Obx(() => GestureDetector(
                    child: Container(
                      width: 110.w,
                      height: 50.w,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(state.tabIndex.value == 1
                              ? 'assets/images/mail_tab_y.png'
                              : 'assets/images/mail_tab_n.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          Positioned(
                            top: 8,
                            child: Text(
                              '故事',
                              style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w700,
                                  color: state.tabIndex.value == 1
                                      ? ColorUtil.color_7C565B
                                      : ColorUtil.color_607C565B),
                            ),
                          ),
                          Visibility(
                            visible: globalStoreData.unreadTalesNum.value > 0,
                            child: Container(
                              margin: const EdgeInsets.only(left: 50, top: 8),
                              child: Image.asset(
                                'assets/images/mail_img_3.png',
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    onTap: () {
                      logic.onCheckTab(1);
                    },
                  )),
            ],
          ),
        ),
        Container(
          width: 375.w,
          height: 70.w,
          margin: const EdgeInsets.only(top: 36),
          child: Image.asset(
            'assets/images/idcar_bom_img1.png',
            width: double.infinity,
            height: 70.w,
            fit: BoxFit.fill,
          ),
        ),
      ],
    );
  }

  /// 成长足迹
  Widget _buildGrowUpView() {
    return Container(
      margin: const EdgeInsets.only(left: 50, right: 44),
      child: GridView.builder(
        shrinkWrap: true,
        itemCount: state.mikaFootstepList.value.length,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 6,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            child: Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/idcar_bom_grid_bg.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  padding: const EdgeInsets.only(
                      left: 14, right: 14, top: 12, bottom: 5),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6.w),
                            child: Image.network(
                              state.mikaFootstepList.value[index]?.img ?? "",
                              width: double.infinity,
                              height: 66.w,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, progress) {
                                if (progress == null) return child;
                                return Image.asset(
                                    'assets/images/id_car_null_img.png');
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                    'assets/images/id_car_null_img.png');
                              },
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 6),
                            child: Text(
                              state.mikaFootstepList.value[index].name ?? "",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 11.sp,
                                  color: ColorUtil.color_7C565B,
                                  fontWeight: FontWeight.w700),
                            ),
                          )
                        ],
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              Jiffy.parse(state
                                      .mikaFootstepList.value[index].createTime!
                                      .substring(0, 10))
                                  .format(pattern: "EEEE"),
                              style: TextStyle(
                                  fontSize: 10.sp,
                                  color: ColorUtil.color_6C6058),
                            ),
                            Text(
                              state.mikaFootstepList.value[index].createTime
                                      ?.substring(0, 10)
                                      .replaceAll("-", "/") ??
                                  "",
                              style: TextStyle(
                                  fontSize: 10.sp,
                                  color: ColorUtil.color_6C6058),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Visibility(
                  visible: logic.isNewFootstepToItem(index),
                  child: Positioned(
                    left: 2,
                    child: Image.asset(
                      'assets/images/idcar_bom_grid_img.png',
                      width: 28.w,
                      height: 34.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              ],
            ),
            onTap: () {
              logic.doHttpFinishFootstep(index);
            },
          );
        },
      ),
    );
  }

  /// 故事
  Widget _buildStoryView() {
    return MediaQuery.removePadding(
      context: Get.context!,
      removeTop: true,
      child: Expanded(
          child: Container(
        margin: const EdgeInsets.only(left: 50, right: 50),
        child: ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return GestureDetector(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: 40.w,
                            height: 30.w,
                            margin: const EdgeInsets.only(top: 2),
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage('assets/images/my_tx.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '0${index + 1}',
                              style: TextStyle(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w700,
                                  color: ColorUtil.color_7D565B),
                            ),
                          ),
                          Visibility(
                            visible: logic.isNewTalesToItem(index),
                            child: Positioned(
                              right: 0,
                              child: Visibility(
                                visible: true,
                                child: Image.asset(
                                  'assets/images/mail_img_3.png',
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(left: 6, right: 6),
                          child: Stack(
                            children: [
                              Container(
                                height: 18.w,
                                margin: const EdgeInsets.only(top: 8),
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        'assets/images/day_hava_img2.png'),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                alignment: Alignment.topCenter,
                                child: Text(
                                  state.mikaTalesList.value[index]?.name ?? "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      fontSize: 13.sp,
                                      color: Colors.transparent,
                                      fontWeight: FontWeight.w700),
                                ),
                              ),
                              Container(
                                margin:
                                    const EdgeInsets.only(left: 6, right: 6),
                                child: Text(
                                  state.mikaTalesList.value[index]?.name ?? "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      fontSize: 13.sp,
                                      color: ColorUtil.color_7C565B,
                                      fontWeight: FontWeight.w700),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      Image.asset(
                        'assets/images/idcar_bom_list_img.png',
                      )
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.only(
                        top: 23, bottom: 23, left: 12, right: 12),
                    child: Image.asset(
                      'assets/images/my_h.webp',
                      width: 285.w,
                      height: 1.w,
                      fit: BoxFit.fill,
                    ),
                  )
                ],
              ),
              onTap: () {
                logic.doHttpFinishTale(index);
              },
            );
          },
          itemCount: state.mikaTalesList.value.length,
        ),
      )),
    );
  }
}
