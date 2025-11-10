import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/constant/ColorUtil.dart';

import '../../../core/widget/appbar/my_appbar.dart';
import '../../../route/Routes.dart';
import 'time_machine_home_logic.dart';
import 'time_machine_home_state.dart';

/// 时光机主页
class TimeMachineHomePage extends StatelessWidget {
  TimeMachineHomePage({Key? key}) : super(key: key);

  final TimeMachineHomeLogic logic = Get.put(TimeMachineHomeLogic());
  final TimeMachineHomeState state = Get.find<TimeMachineHomeLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Lottie.asset(
              "assets/lottie/time/data.json",
              fit: BoxFit.cover, // 确保覆盖整个区域
              repeat: true,
              reverse: true,
            ),
          ),
          Column(
            children: [
              Container(
                width: double.infinity,
                height: 44 + 46,
                padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      child: Container(
                        width: 70.w,
                        height: 44.h,
                        color: Colors.transparent,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 18, right: 18),
                        child: Image.asset(
                          'assets/images/appbar_back.png',
                        ),
                      ),
                      onTap: () {
                        Get.back();
                      },
                    ),
                    Obx(() => Row(
                      children: [
                        Visibility(
                          visible: state.newFootstepList.value.length >= 1,
                          child: GestureDetector(
                            child: Stack(
                              alignment: Alignment.bottomCenter,
                              children: [
                                Visibility(
                                  visible: state.pageIndex.value == 0,
                                  child: Image.asset(
                                    'assets/images/time_img5.png',
                                  ),
                                ),
                                Container(
                                  width: 100.w,
                                  color: Colors.transparent,
                                  alignment: Alignment.center,
                                  child: Text(
                                    '成长足迹',
                                    style: TextStyle(
                                      fontSize: 20.sp,
                                      color: state.pageIndex.value == 0 ? ColorUtil.color_7C565B : ColorUtil.color_507C565B,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: 'jnbbhFont',
                                    ),
                                  ),
                                )
                              ],
                            ),
                            onTap: (){
                              state.pageController.jumpToPage(0);
                            },
                          ),
                        ),
                        Visibility(
                          visible: state.newFootstepList.value.length >= 1 && state.newTaleList.value.length >= 1,
                          child: SizedBox(width: 28.w,),
                        ),
                        Visibility(
                          visible: state.newTaleList.value.length >= 1,
                          child: GestureDetector(
                            child: Stack(
                              alignment: Alignment.bottomCenter,
                              children: [
                                Visibility(
                                  visible: state.pageIndex.value == 1,
                                  child: Image.asset(
                                    'assets/images/time_img5.png',
                                    width: 40.w,
                                    height: 12.h,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                Container(
                                  width: 100.w,
                                  color: Colors.transparent,
                                  alignment: Alignment.center,
                                  child: Text(
                                    '故事',
                                    style: TextStyle(
                                      fontSize: 20.sp,
                                      color: state.pageIndex.value == 0 ? ColorUtil.color_507C565B : ColorUtil.color_7C565B,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: 'jnbbhFont',
                                    ),
                                  ),
                                )
                              ],
                            ),
                            onTap: (){
                              state.pageController.jumpToPage(1);
                            },
                          ),
                        )
                      ],
                    )),
                    Container(
                      color: Colors.transparent,
                      width: 70.w,
                    )
                  ],
                ),
              ),
              Expanded(
                child: Obx(() => PageView.builder(
                  itemBuilder: (context, index) {
                    return Obx(() => _getPageByIndex(index));
                  },
                  itemCount: state.pageCount.value,
                  onPageChanged: (index) {
                    state.pageIndex.value = index;
                  },
                  controller: state.pageController,
                )),
              )
            ],
          )
        ],
      ),
    );
  }

  /// 返回每个页面子组件
  Widget _getPageByIndex(int index) {
    Widget widgetView = Container();
    switch (index) {
      case 0:
        if(state.newFootstepList.value.length >= 1 && state.newTaleList.value.length < 1){
          widgetView = _buildGrowUpView();
        }else if(state.newFootstepList.value.length < 1 && state.newTaleList.value.length >= 1){
          widgetView = _buildStoryView();
        }else{
          widgetView = _buildGrowUpView();
        }
        break;
      case 1:
        if(state.newFootstepList.value.length >= 1 && state.newTaleList.value.length < 1){
          widgetView = _buildGrowUpView();
        }else if(state.newFootstepList.value.length < 1 && state.newTaleList.value.length >= 1){
          widgetView = _buildStoryView();
        }else{
          widgetView = _buildStoryView();
        }
        break;
    }
    return widgetView;
  }

  /// 成长足迹
  Widget _buildGrowUpView() {
    return Container(
      margin: const EdgeInsets.only(top: 24, left: 14, right: 14),
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: state.newFootstepList.value.length,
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
                                image:
                                AssetImage('assets/images/idcar_bom_grid_bg.png'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            padding: const EdgeInsets.only(
                                left: 18, right: 18, top: 12, bottom: 5),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(6.w),
                                      child: Image.network(
                                        state.newFootstepList.value[index]?.img ?? "",
                                        width: double.infinity,
                                        height: 92.h,
                                        fit: BoxFit.cover,
                                        loadingBuilder: (context, child, progress) {
                                          if (progress == null) return child;
                                          return Image.asset('assets/images/id_car_null_img.png');
                                        },
                                        errorBuilder: (context, error, stackTrace) {
                                          return Image.asset('assets/images/id_car_null_img.png');
                                        },
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(top: 6),
                                      child: Text(
                                        state.newFootstepList.value[index]?.name ?? "",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            fontSize: 12.sp,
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
                                        Jiffy.parse(state.newFootstepList.value[index].createTime!.substring(0,10)).format(pattern: "EEEE"),
                                        style: TextStyle(
                                            fontSize: 10.sp, color: ColorUtil.color_6C6058),
                                      ),
                                      Text(
                                        state.newFootstepList.value[index].createTime?.substring(0,10).replaceAll("-", "/") ?? "",
                                        style: TextStyle(
                                            fontSize: 10.sp, color: ColorUtil.color_6C6058),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Visibility(
                            visible: true,
                            child: Positioned(
                              left: 2,
                              child: Image.asset(
                                'assets/images/idcar_bom_grid_img.png',
                                width: 30.w,
                                height: 34.h,
                                fit: BoxFit.contain,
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
                Container(
                  height: 110.h,
                )
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: GestureDetector(
              child:Container(
                width: double.infinity,
                height: 110.h,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [ColorUtil.color_14ffffff, Colors.white],
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 276.w,
                      height: 54.h,
                      margin: const EdgeInsets.only(top: 20),
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/time_img2.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Text(
                        '去首页',
                        style: TextStyle(
                            color: ColorUtil.color_7C565B,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700),
                      ),
                    )
                  ],
                ),
              ),
              onTap: (){
                Get.back();
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 故事
  Widget _buildStoryView() {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 48, bottom: 20, left: 8),
          padding: const EdgeInsets.only(left: 50, right: 50, top: 50, bottom: 50),
          width: 347.w,
          height: 552.h,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/time_img3.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: MediaQuery.removePadding(
            context: Get.context!,
            removeTop: true,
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
                                visible: true,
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
                            child: IntrinsicWidth(
                              child: Container(
                                margin: const EdgeInsets.only(left: 6, right: 6),
                                child: Stack(
                                  children: [
                                    IntrinsicWidth(
                                      child: Container(
                                        height: 18.h,
                                        margin: const EdgeInsets.only(top: 8),
                                        padding: const EdgeInsets.only(right: 12),
                                        decoration: const BoxDecoration(
                                          image: DecorationImage(
                                            image: AssetImage(
                                                'assets/images/day_hava_img2.png'),
                                            fit: BoxFit.fill,
                                          ),
                                        ),
                                        alignment: Alignment.topCenter,
                                        child: Text(
                                          state.newTaleList.value[index]?.name ?? "",
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                              fontSize: 13.sp,
                                              color: Colors.transparent,
                                              fontWeight: FontWeight.w700),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(left: 6, right: 6),
                                      child: Text(
                                        state.newTaleList.value[index]?.name ?? "",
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
                          height: 1.h,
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
              itemCount: state.newTaleList.value.length,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 24, left: 14),
          width: 341.w,
          height: 70.h,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/time_img4.png'),
              fit: BoxFit.fill,
            ),
          ),

        )
      ],
    );
  }
}
