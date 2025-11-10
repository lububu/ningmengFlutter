import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_sp_util.dart';

import 'comic_logic.dart';
import 'comic_state.dart';

/// 漫画
class ComicPage extends StatelessWidget {
  ComicPage({Key? key}) : super(key: key);

  final ComicLogic logic = Get.put(ComicLogic(), tag: MySPUtil.get("comicKey"));
  final ComicState state = Get.find<ComicLogic>(tag: MySPUtil.get("comicKey")).state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtil.color_F9F7F5,
      body: Stack(
        children: [
          Obx(() => GestureDetector(
                onTap: () {
                  logic.onGroupClick();
                },
                child: Container(
                  margin: const EdgeInsets.only(top: 26),
                  padding: EdgeInsets.only(top: state.statusBarHeight.value),
                  child: SingleChildScrollView(
                    child: Stack(
                      children: [
                        _buildAnimatedImage(
                            0, state.awards.value?.imgs?[0] ?? ""),
                        Container(
                          margin: const EdgeInsets.only(top: 224 - 17),
                          child: _buildAnimatedImage(
                              1, state.awards.value?.imgs?[1] ?? ""),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 224 + 224),
                          child: _buildAnimatedImage(
                              2, state.awards.value?.imgs?[2] ?? ""),
                        ),
                        Container(
                          margin:
                              const EdgeInsets.only(top: 224 + 224 + 224 - 17),
                          child: _buildAnimatedImage(
                              3, state.awards.value?.imgs?[3] ?? ""),
                        )
                      ],
                    ),
                  ),
                ),
              )),
          Obx(
            () => Container(
              width: double.infinity,
              padding:
                  EdgeInsets.only(top: state.statusBarHeight.value, right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if(state.isIdCar.value != "")
                    GestureDetector(
                      child: Container(
                        width: 100.w,
                        height: 44.h,
                        color: Colors.transparent,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 18, right: 18),
                        child: Image.asset(
                          'assets/images/appbar_back.png',
                        ),
                      ),
                      onTap: () {
                        logic.back();
                      },
                    ),
                  if (!(state.awards.value?.required ?? true))
                    GestureDetector(
                      child: Container(
                        width: 100.w,
                        height: 44.h,
                        color: Colors.transparent,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 18, right: 18),
                        child: Image.asset(
                          'assets/images/appbar_back.png',
                        ),
                      ),
                      onTap: () {
                        logic.back();
                      },
                    ),
                  const Spacer(),
                  GestureDetector(
                    child: Image.asset(
                      'assets/images/mh_tg.png',
                      fit: BoxFit.fill,
                    ),
                    onTap: () {
                      logic.skip();
                    },
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 渐显图片组件
  Widget _buildAnimatedImage(int index, String path) {
    return Obx(() => AnimatedOpacity(
          opacity: state.opacityList[index],
          duration: const Duration(milliseconds: 500),
          child: Image.network(
            path,
            fit: BoxFit.cover,
            width: MediaQuery.of(Get.context!).size.width,
            errorBuilder: (ctx, error, ss) {
              return AnimatedOpacity(
                opacity: 0,
                duration: const Duration(milliseconds: 0),
                child: Image.asset(
                  'assets/images/mh_test_img1.png',
                  fit: BoxFit.cover,
                  width: MediaQuery.of(Get.context!).size.width,
                ),
              );
            },
          ),
        ));
  }
}
