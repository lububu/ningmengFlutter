import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constant/ColorUtil.dart';

Widget ListViewWidget(BuildContext context, Widget buildMenuButton) {
  return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      removeBottom: true,
      child: ListView.builder(
        itemCount: 4,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Stack(
            children: [
              Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..scale(index % 2 == 1 ? -1.0 : 1.0, 1.0),
                child: Container(
                  width: double.infinity,
                  height: 85.h,
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        'assets/images/markeing_item_bg.webp',
                      ),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                height: 85.h,
                margin: const EdgeInsets.only(left: 18, right: 18),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Stack(
                        alignment: Alignment.centerLeft,
                        children: [
                          Image.asset('assets/images/markeing_item_reward_bg.webp', width: 69.w, height: 45.h),
                          Positioned(
                            left: 12.w,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset('assets/images/marketing_xhs.webp', width: 22.w, height: 22.w),
                                Text(
                                  '300',
                                  style: TextStyle(
                                      fontSize: 10.sp,
                                      color: ColorUtil.color_845D5B
                                  ),
                                )
                              ],
                            ),
                          ),
                          Positioned(
                            left: 52.w,
                            child: Text(
                              '关注微博官方账号',
                              style: TextStyle(
                                  fontSize: 13.sp,
                                  color: ColorUtil.color_845D5B,
                                  fontWeight: FontWeight.w700
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    buildMenuButton
                  ],
                ),
              )
            ],
          );
        },
      )
  );
}