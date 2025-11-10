import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';

import '../constant/ColorUtil.dart';

/// 安利教程图片弹窗
class MarketingSubmitTutorialBottom extends StatefulWidget {

  final List<String> imgs;

  MarketingSubmitTutorialBottom({
    Key? key,
    required this.imgs
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _MarketingSubmitTutorialBottom();
  }
}

class _MarketingSubmitTutorialBottom extends State<MarketingSubmitTutorialBottom> {

  final PageController pageController = PageController();

  var pageIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: double.infinity,
          height: 54.h,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/marketing_submit_tutorial_top_img.png'),
              fit: BoxFit.fill,
            ),
          ),
        ),
        Container(
          color: ColorUtil.color_FFFBF5,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 左侧箭头
                  Expanded(child: GestureDetector(
                    child: Container(
                      color: Colors.transparent,
                      child: pageIndex == 0 ? Container(width: 13.w) : Image.asset(
                        'assets/images/marketing_submit_tutorial_left.webp',
                        width: 13.w,
                        height: 24.h,
                      ),
                    ),
                    onTap: (){
                      pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeIn);
                    },
                  )),

                  Container(
                    width: 260.w,
                    height: 427.h,
                    child: PageView.builder(
                      itemCount: widget.imgs.length,
                      controller: pageController,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(widget.imgs[index]),
                              fit: BoxFit.fill,
                            ),
                          ),
                        );
                      },
                      onPageChanged: (index){
                        setState(() {
                          pageIndex = index;
                        });
                      },
                    ),
                  ),

                  // 右侧箭头
                  Expanded(child: GestureDetector(
                    child: Container(
                      color: Colors.transparent,
                      child: Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()..scale(-1.0, 1.0),
                        child: pageIndex == widget.imgs.length - 1 ? Container(width: 13.w) : Image.asset(
                          'assets/images/marketing_submit_tutorial_left.webp',
                          width: 13.w,
                          height: 24.h,
                        ),
                      ),
                    ),
                    onTap: (){
                      pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeIn);
                    },
                  ))
                ],
              ),
              GestureDetector(
                child: Container(
                  width: 214.w,
                  height: 50.h,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/marketing_submit_tutorial_btn.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(top: 25.h, bottom: 25.h),
                  child: Text(
                    '我知道啦',
                    style: TextStyle(
                        fontSize: 16.sp,
                        color: ColorUtil.color_845D5B,
                        fontWeight: FontWeight.w700),
                  ),
                ),
                onTap: (){
                  Get.back();
                },
              )
            ],
          ),
        )
      ],
    );
  }
}

