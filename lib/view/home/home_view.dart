import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/view/contact/contact_logic.dart';

import '../../constant/ColorUtil.dart';
import '../../core/utils/my_toast_util.dart';
import '../../utils/utils.dart';
import '../mine/mine_widget/MineReleaseLogoutDlalog.dart';
import '../../dialog/home_infomation_bottom.dart';
import '../../dialog/home_matched_bottom.dart';
import '../../dialog/home_matched_progress_dialog.dart';
import '../../route/Routes.dart';
import 'home_logic.dart';
import 'home_state.dart';

/// 首页
class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final HomeLogic logic = Get.put(HomeLogic());
  final HomeState state = Get.find<HomeLogic>().state;
  UserManager userCenter = Get.find<UserManager>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => Container(
          padding: EdgeInsets.only(
              top: state.statusBarHeight.value + 14, left: 16, right: 16),
          decoration: state.isMatched.value == false
              ? const BoxDecoration(
                  color: ColorUtil.color_fefcfd,
                  image: DecorationImage(
                    image: AssetImage('assets/images/home_bg.png'),
                    fit: BoxFit.fill,
                  ),
                )
              : const BoxDecoration(
                  color: ColorUtil.color_fefcfd,
                  image: DecorationImage(
                    image: AssetImage('assets/images/gird_bg.webp'),
                    fit: BoxFit.fill,
                  ),
                ),
          child: Column(
            children: [
              Container(
                height: 44.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(() => Text(
                          state.isMatched.value == false
                              ? 'Hi~${state.mName}'
                              : 'Mika',
                          style: TextStyle(
                              fontSize: 16.sp, fontWeight: FontWeight.w600),
                        )),
                    Row(
                      children: [
                        /*GestureDetector(
                          child: Container(
                            padding: const EdgeInsets.only(right: 4),
                            child: Image.asset(
                              'assets/images/home_top_wenjuan.png',
                            ),
                          ),
                          onTap: () {
                            if (logic.needShowBindDialog()) {
                              return;
                            }
                          },
                        ),
                        SizedBox(width: 8.w),*/
                        GestureDetector(
                          child: Image.asset(
                            'assets/images/home_top_grzx.png',
                          ),
                          onTap: () {
                            Get.toNamed(Routes.mine)?.then((value) {
                              if (value == 'invitation') {
                                logic.needShowBindDialog();
                              }
                            });
                          },
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      state.isMatched.value == false
                          ? matchedNoWidget()
                          : matchedYesWidget()
                    ],
                  ),
                ),
              ),
              Container(
                height: 78.h,
                alignment: Alignment.bottomCenter,
                margin: EdgeInsets.only(
                    bottom: state.bottomNaviHeight.value, top: 12),
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Container(
                      height: 66.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/home_bom_bg.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Positioned(
                      child: Container(
                        margin: const EdgeInsets.only(left: 40, right: 40),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (logic.needShowBindDialog()) {
                                  return;
                                }
                                Get.toNamed(Routes.dripMain);
                              },
                              child: Container(
                                width: 50.w,
                                child: Column(
                                  children: [
                                    Image.asset(
                                      'assets/images/home_navi_diandi.png',
                                      fit: BoxFit.fill,
                                    ),
                                    SizedBox(
                                      height: 4.h,
                                    ),
                                    Text(
                                      '点滴',
                                      style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                          color: ColorUtil.color_54342F),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            GestureDetector(
                              child: Container(
                                width: 50.w,
                                child: Column(
                                  children: [
                                    Image.asset(
                                      'assets/images/home_navi_zhaota.png',
                                      fit: BoxFit.fill,
                                    ),
                                    SizedBox(
                                      height: 4.h,
                                    ),
                                    Text(
                                      '找Ta',
                                      style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                          color: ColorUtil.color_54342F),
                                    )
                                  ],
                                ),
                              ),
                              onTap: () {
                                if (logic.needShowBindDialog()) {
                                  return;
                                }
                                openChat();
                              },
                            ),
                            GestureDetector(
                              child: Container(
                                child: Column(
                                  children: [
                                    Image.asset(
                                      'assets/images/home_navi_jinianri.png',
                                      fit: BoxFit.fill,
                                    ),
                                    SizedBox(
                                      height: 4.h,
                                    ),
                                    Text(
                                      '纪念日',
                                      style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                          color: ColorUtil.color_54342F),
                                    )
                                  ],
                                ),
                              ),
                              onTap: () {
                                if (logic.needShowBindDialog()) {
                                  return;
                                }
                                Get.toNamed(Routes.commemorate);
                              },
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ))),
    );
  }

  /// 未匹配
  Widget matchedNoWidget() {
    return GestureDetector(
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: 60),
        child: Image.asset(
          'assets/images/home_center_img.png',
        ),
      ),
      onTap: () {
        logic.needShowBindDialog();
      },
    );
  }

  /// 匹配成功
  Widget matchedYesWidget() {
    return Stack(
      children: [
        Obx(() => Column(
              children: [
                bestieCertificateWidget(),
                state.writeDiaryType.value == 0 ||
                        state.writeDiaryType.value == 1
                    ? diaryDefaultWidget()
                    : diaryExistWidget()
              ],
            )),
        Container(
          height: 285.h + 16.h + 10.h,
          margin: const EdgeInsets.only(left: 50, right: 50, top: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Image.asset(
                'assets/images/home_lianjie.png',
              ),
              Image.asset(
                'assets/images/home_lianjie.png',
              )
            ],
          ),
        ),
        /*Positioned(
          top: 275.h,
          left: 53,
          child: Image.asset(
            'assets/images/home_lianjie.png',
          ),
        ),
        Positioned(
          top: 275.h,
          right: 53,
          child: Image.asset(
            'assets/images/home_lianjie.png',
          ),
        )*/
      ],
    );
  }

  /// 闺蜜证
  Widget bestieCertificateWidget() {
    return Container(
      width: double.infinity,
      height: 285.h,
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(
          color: ColorUtil.color_908585,
          width: 1.5.w,
        ),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                margin: const EdgeInsets.only(left: 26),
                padding: const EdgeInsets.only(top: 16, bottom: 12),
                child: Text(
                  '闺蜜证',
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorUtil.color_54342F),
                ),
              ),
              GestureDetector(
                child: Container(
                  color: Colors.transparent,
                  padding: const EdgeInsets.only(
                      left: 26, right: 26, top: 16, bottom: 12),
                  child: Image.asset(
                    'assets/images/home_more.png',
                  ),
                ),
                onTap: () {
                  Get.bottomSheet(
                      isScrollControlled: true,
                      enableDrag: false,
                      PopScope(
                        canPop: false,
                        child: HomeInfomationBottom(
                          onCancel: () {},
                          onConfirm: () {},
                        ),
                      ));
                },
              )
            ],
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(left: 10, right: 10, top: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 72.w,
                          height: 72.w,
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: ColorUtil.color_fefcfd,
                            image: DecorationImage(
                              image:
                                  AssetImage('assets/images/home_head_bg1.webp'),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: state.mHead.value != ''
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.network(
                                    state.mHead.value,
                                    fit: BoxFit.fill,
                                  ),
                                )
                              : Container(
                                  width: 72.w,
                                  height: 72.w,
                                  decoration: BoxDecoration(
                                    color: ColorUtil.color_fefcfd,
                                    borderRadius: BorderRadius.circular(16),
                                    image: DecorationImage(
                                      image: logic.userCenter.user?.defaultHead() ?? assetPath("default_head_1.webp") ,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                        ),
                        SizedBox(width: 30.w),
                        Container(
                          width: 130.w,
                          height: 72.h,
                          padding: const EdgeInsets.only(top: 2, bottom: 2),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text('姓名：',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: ColorUtil.color_908585,
                                        fontWeight: FontWeight.w600,
                                      )),
                                  SizedBox(
                                    width: 86.w,
                                    child: Text(state.mName.value,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_54342F,
                                          fontWeight: FontWeight.w600,
                                          decoration: TextDecoration.none,
                                        )),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  Text('年龄：',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: ColorUtil.color_908585,
                                        fontWeight: FontWeight.w600,
                                      )),
                                  SizedBox(
                                    width: 86.w,
                                    child: Text(state.mBirthday.value,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_54342F,
                                          fontWeight: FontWeight.w600,
                                          decoration: TextDecoration.none,
                                        )),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  Text('星座：',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: ColorUtil.color_908585,
                                        fontWeight: FontWeight.w600,
                                      )),
                                  SizedBox(
                                    width: 86.w,
                                    child: Text(state.mConstellation.value,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_54342F,
                                          fontWeight: FontWeight.w600,
                                          decoration: TextDecoration.none,
                                        )),
                                  )
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 72.w,
                          height: 72.w,
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: ColorUtil.color_fefcfd,
                            image: DecorationImage(
                              image:
                                  AssetImage('assets/images/home_head_bg1.webp'),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: state.otherHead.value != ''
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.network(state.otherHead.value,
                                      fit: BoxFit.fill),
                                )
                              : Container(
                                  width: 72.w,
                                  height: 72.w,
                                  decoration: BoxDecoration(
                                    color: ColorUtil.color_fefcfd,
                                    borderRadius: BorderRadius.circular(16),
                                    image: DecorationImage(
                                      image: userCenter.user?.otherDefaultHead() ?? assetPath("default_head_2.webp"),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                        ),
                        SizedBox(width: 30.w),
                        Container(
                          width: 130.w,
                          height: 72.h,
                          padding: const EdgeInsets.only(top: 2, bottom: 2),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text('姓名：',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: ColorUtil.color_908585,
                                        fontWeight: FontWeight.w600,
                                      )),
                                  SizedBox(
                                    width: 86.w,
                                    child: Text(state.otherName.value,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_54342F,
                                          fontWeight: FontWeight.w600,
                                          decoration: TextDecoration.none,
                                        )),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  Text('年龄：',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: ColorUtil.color_908585,
                                        fontWeight: FontWeight.w600,
                                      )),
                                  SizedBox(
                                    width: 86.w,
                                    child: Text(state.otherBirthday.value,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_54342F,
                                          fontWeight: FontWeight.w600,
                                          decoration: TextDecoration.none,
                                        )),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  Text('星座：',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: ColorUtil.color_908585,
                                        fontWeight: FontWeight.w600,
                                      )),
                                  SizedBox(
                                    width: 86.w,
                                    child: Text(state.otherConstellation.value,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: ColorUtil.color_54342F,
                                          fontWeight: FontWeight.w600,
                                          decoration: TextDecoration.none,
                                        )),
                                  )
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 34, right: 34, top: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '领证日期：${state.receiveStr.value}',
                          style: TextStyle(
                              fontSize: 12.sp, color: ColorUtil.color_908585),
                        ),
                        Text(
                          '有效期：永久',
                          style: TextStyle(
                              fontSize: 12.sp, color: ColorUtil.color_908585),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 双方都没有日记或只有对方有日记
  Widget diaryDefaultWidget() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 290.h,
          margin: const EdgeInsets.only(top: 16),
          padding: const EdgeInsets.only(top: 16, bottom: 10),
          decoration: BoxDecoration(
            color: Colors.transparent,
            border: Border.all(
              color: ColorUtil.color_908585,
              width: 1.5.w,
            ),
            borderRadius: BorderRadius.circular(32),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: const EdgeInsets.only(left: 26),
                    child: Text(
                      '闺闺日记',
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: ColorUtil.color_54342F),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 26),
                    child: Row(
                      children: [
                        Text(
                          state.toDay.value,
                          style: TextStyle(
                              fontSize: 20.sp,
                              color: ColorUtil.color_54342F,
                              fontWeight: FontWeight.w700),
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          state.toYearMonth.value,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: ColorUtil.color_54342F,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(left: 10, right: 10, top: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(left: 16, top: 28),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '用日记\n和闺蜜分享你的世界',
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      color: ColorUtil.color_54342F,
                                      fontWeight: FontWeight.w600),
                                ),
                                GestureDetector(
                                  child: Container(
                                    width: 110.w,
                                    height: 36.h,
                                    margin: const EdgeInsets.only(top: 25),
                                    decoration: BoxDecoration(
                                      color: ColorUtil.color_F3A2CC,
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      '写日记',
                                      style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white),
                                    ),
                                  ),
                                  onTap: () {
                                    Get.toNamed(Routes.createDiary);
                                  },
                                )
                              ],
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(right: 16, top: 30),
                            child: Image.asset(
                              'assets/images/home_img_riji.png',
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Container(
                        margin: const EdgeInsets.only(left: 16, right: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/home_riji_img1.png',
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    '烦躁',
                                    style: TextStyle(
                                        fontSize: 10.sp,
                                        color: ColorUtil.color_908585),
                                  )
                                ],
                              ),
                              onTap: () {
                                logic.toCreateDiary('0');
                              },
                            ),
                            GestureDetector(
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/home_riji_img2.png',
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    '难过',
                                    style: TextStyle(
                                        fontSize: 10.sp,
                                        color: ColorUtil.color_908585),
                                  )
                                ],
                              ),
                              onTap: () {
                                logic.toCreateDiary('1');
                              },
                            ),
                            GestureDetector(
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/home_riji_img3.png',
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    '平静',
                                    style: TextStyle(
                                        fontSize: 10.sp,
                                        color: ColorUtil.color_908585),
                                  )
                                ],
                              ),
                              onTap: () {
                                logic.toCreateDiary('2');
                              },
                            ),
                            GestureDetector(
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/home_riji_img4.png',
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    '开心',
                                    style: TextStyle(
                                        fontSize: 10.sp,
                                        color: ColorUtil.color_908585),
                                  )
                                ],
                              ),
                              onTap: () {
                                logic.toCreateDiary('3');
                              },
                            ),
                            GestureDetector(
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/home_riji_img5.png',
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    '幸福',
                                    style: TextStyle(
                                        fontSize: 10.sp,
                                        color: ColorUtil.color_908585),
                                  )
                                ],
                              ),
                              onTap: () {
                                logic.toCreateDiary('4');
                              },
                            ),
                            GestureDetector(
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/home_riji_img6.png',
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    '疲倦',
                                    style: TextStyle(
                                        fontSize: 10.sp,
                                        color: ColorUtil.color_908585),
                                  )
                                ],
                              ),
                              onTap: () {
                                logic.toCreateDiary('5');
                              },
                            ),
                            GestureDetector(
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/home_riji_img7.png',
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    '兴奋',
                                    style: TextStyle(
                                        fontSize: 10.sp,
                                        color: ColorUtil.color_908585),
                                  )
                                ],
                              ),
                              onTap: () {
                                logic.toCreateDiary('6');
                              },
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),

        /// 对方
        Visibility(
          visible: state.writeDiaryType.value == 1,
          child: GestureDetector(
            child: Container(
              height: 72.h,
              margin: const EdgeInsets.only(top: 14),
              padding: const EdgeInsets.only(left: 16, right: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/home_riji_1.png',
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(left: 12),
                      alignment: Alignment.centerLeft,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '闺闺的心情日记新鲜出炉！',
                            style: TextStyle(
                                fontSize: 12.sp, color: ColorUtil.color_54342F),
                          ),
                          Text(
                            '快去给她一个拥抱！',
                            style: TextStyle(
                                fontSize: 12.sp, color: ColorUtil.color_54342F),
                          )
                        ],
                      ),
                    ),
                  ),
                  Image.asset(
                    'assets/images/home_riji_right.png',
                  )
                ],
              ),
            ),
            onTap: () {
              Get.toNamed(Routes.detailsDiary)?.then((value) {
                logic.loadDiaryMoods();
              });
            },
          ),
        )
      ],
    );
  }

  /// 双方都有日记或只有自己有日记
  Widget diaryExistWidget() {
    return Container(
      width: double.infinity,
      height: 300.h,
      margin: const EdgeInsets.only(top: 16),
      child: Stack(
        children: [
          GestureDetector(
            onTap: () {
              Get.toNamed(Routes.detailsDiary)?.then((value) {
                logic.loadDiaryMoods();
              });
            },
            child: Container(
              width: double.infinity,
              height: 290.h,
              padding: const EdgeInsets.only(top: 16, bottom: 10),
              decoration: BoxDecoration(
                border: Border.all(
                  color: ColorUtil.color_908585,
                  width: 1.5.w,
                ),
                borderRadius: BorderRadius.circular(32),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(left: 26),
                        child: Text(
                          '闺闺日记',
                          style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              color: ColorUtil.color_54342F),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 26),
                        child: Row(
                          children: [
                            Text(
                              state.toDay.value,
                              style: TextStyle(
                                  fontSize: 20.sp,
                                  color: ColorUtil.color_54342F,
                                  fontWeight: FontWeight.w700),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              state.toYearMonth.value,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: ColorUtil.color_54342F,
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  Expanded(
                    child: Container(
                      margin:
                          const EdgeInsets.only(left: 10, right: 10, top: 8),
                      padding: const EdgeInsets.only(top: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(left: 16),
                                child: Text(
                                  '今日心情日记已同步\n默契百分百！',
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      color: ColorUtil.color_54342F,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.only(right: 28),
                                child: Image.asset(
                                  'assets/images/home_riji_right1.png',
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 12.h,
                          ),
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(left: 16, right: 16),
                            child: Column(
                              children: [
                                Obx(() => GridView.builder(
                                      shrinkWrap: true,
                                      itemCount:
                                          state.otherSideItems.value.length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 0),
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 7,
                                        mainAxisSpacing: 10,
                                        crossAxisSpacing: 6,
                                        childAspectRatio: 0.94,
                                      ),
                                      itemBuilder: (context, index) {
                                        return Obx(() => Image.asset(
                                            '${state.otherSideItems.value[index].imgUrl}',
                                            width: 38.w,
                                            height: 38.h));
                                      },
                                    )),
                                Obx(() => GridView.builder(
                                      shrinkWrap: true,
                                      itemCount: state.mySideItems.length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 0),
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 7,
                                        mainAxisSpacing: 10,
                                        crossAxisSpacing: 6,
                                        childAspectRatio: 0.94,
                                      ),
                                      itemBuilder: (context, index) {
                                        return Image.asset(
                                            '${state.mySideItems.value[index].imgUrl}',
                                            width: 38.w,
                                            height: 38.h);
                                      },
                                    )),
                                SizedBox(
                                  height: 8.h,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: state.weekItems,
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          Positioned(
              bottom: 0,
              left: 34,
              right: 34,
              child: state.writeDiaryType.value == 2
                  ? diaryMyExistBtn()
                  : state.writeDiaryType.value == 3
                      ? diaryBothSidesBtn()
                      : Container())
        ],
      ),
    );
  }

  /// 双方都有日记 按钮
  Widget diaryBothSidesBtn() {
    return GestureDetector(
      child: Container(
        height: 48.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: ColorUtil.color_F1A3C5,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '今天的我们，心有灵犀！去看看',
              style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white),
            ),
            Image.asset(
              'assets/images/home_riji_right2.png',
            )
          ],
        ),
      ),
      onTap: () {
        Get.toNamed(Routes.detailsDiary)?.then((value) {
          logic.loadDiaryMoods();
        });
      },
    );
  }

  /// 自己有日记对方无日记 按钮
  Widget diaryMyExistBtn() {
    return GestureDetector(
      child: Container(
        height: 48.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: ColorUtil.color_B5AAAA,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '催一催Ta',
              style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white),
            ),
            Image.asset(
              'assets/images/home_riji_right3.png',
            )
          ],
        ),
      ),
      onTap: () {
        logic.sendMessage('我已书就日记，盼你续写～');
      },
    );
  }
}
