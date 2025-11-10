import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';

import 'mine_music_logic.dart';
import 'mine_music_state.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';

class MineMusicPage extends StatelessWidget {
  MineMusicPage({Key? key}) : super(key: key);

  final MineMusicLogic logic = Get.put(MineMusicLogic());
  final MineMusicState state = Get.find<MineMusicLogic>().state;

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
          // alignment: Alignment.center,
          children: [
            ListView(
              children: [
                Container(
                  alignment: Alignment.topCenter,
                  margin: const EdgeInsets.only(top: 40),
                  height: 8.h,
                ),
                Stack(
                  children: [
                    Container(
                      margin:
                      const EdgeInsets.only(left: 18, right: 18, top: 12),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/my_bg1.webp'),
                            fit: BoxFit.fill, // 完全填充
                          ),
                        ),
                        child: Column(
                          children: [
                            GestureDetector(
                              child: Container(
                                padding: const EdgeInsets.only(top: 24, bottom: 24),
                                color: Colors.transparent,
                                child: Row(
                                  spacing: 8.w,
                                  children: [
                                    Text(
                                      '背景音乐',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: ColorUtil.color_845D5B,
                                      ),
                                    ),

                                    Expanded(child: Container()), // 占位

                                    Obx(() => Image.asset(
                                      state.isMusicBg.value == true ? 'assets/images/mine_music_y.webp' : 'assets/images/mine_music_n.webp',
                                      width: 40.w,
                                      height: 22.h,
                                      fit: BoxFit.fill,
                                    )),
                                  ],
                                ),
                              ),
                              onTap: (){
                                logic.changeMusicBg();
                              },
                            ),
                            Image.asset(
                              'assets/images/my_h.webp',
                              width: 285.w,
                              height: 1.h,
                              fit: BoxFit.fill,
                            ),
                            GestureDetector(
                              child: Container(
                                padding: const EdgeInsets.only(top: 24, bottom: 24),
                                color: Colors.transparent,
                                child: Row(
                                  spacing: 8.w,
                                  children: [
                                    Text(
                                      '音效',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: ColorUtil.color_845D5B,
                                      ),
                                    ),

                                    Expanded(child: Container()), // 占位

                                    Obx(() => Image.asset(
                                      state.isMusicSound.value == true ? 'assets/images/mine_music_y.webp' : 'assets/images/mine_music_n.webp',
                                      width: 40.w,
                                      height: 22.h,
                                      fit: BoxFit.fill,
                                    )),
                                  ],
                                ),
                              ),
                              onTap: (){
                                logic.changeMusicSound();
                              },
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            MyAppBar(
              context,
              false,
              title: '音乐音效',
              rightType: 2,
              paddingTop: MediaQuery.of(context).padding.top,
            ),
          ],
        ),
      ),
    );
  }
}
