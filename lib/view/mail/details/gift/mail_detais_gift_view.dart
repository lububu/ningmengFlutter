import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../core/widget/appbar/my_appbar.dart';
import '../../../../core/widget/datetime_picker/date_format.dart';
import '../../../../utils/utils.dart';
import 'mail_detais_gift_logic.dart';
import 'mail_detais_gift_state.dart';

class MailDetaisGiftPage extends StatelessWidget {
  MailDetaisGiftPage({Key? key}) : super(key: key);

  final MailDetaisGiftLogic logic = Get.put(MailDetaisGiftLogic());
  final MailDetaisGiftState state = Get.find<MailDetaisGiftLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildBg(),
          _buildBgImg(),
          Obx(() => MyAppBar(
            context,
            false,
            title: '${state.bean.value?.title}',
            rightType: 2,
            paddingTop: MediaQuery.of(context).padding.top,
            bgColor: Colors.transparent,
          )),
          _buildContext(context),
          Positioned(
            bottom: 0,
            child: Image.asset(
              'assets/images/mail_gift_details_img2.webp',
              width: 375.w,
              height: 376.w,
              fit: BoxFit.fill,
            ),
          )
        ],
      ),
    );
  }

  /// 背景图
  Widget _buildBg() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/gird_bg.png'),
          fit: BoxFit.fill,
        ),
      ),
    );
  }

  /// 背景层叠图片
  Widget _buildBgImg() {
    return Positioned(
      right: 0,
      top: 30,
      child: Image.asset(
        'assets/images/mail_img1.png',
        opacity: const AlwaysStoppedAnimation(0.5),
        width: 194.w,
        height: 125.h,
        fit: BoxFit.fill,
      ),
    );
  }

  /// 中间内容
  Widget _buildContext(BuildContext context) {
    final formatter = DateFormat('yyyy-MM-dd');

    return Positioned(
      top: MediaQuery.of(context).padding.top + 32,
      bottom: 0,
      child: Container(
        width: 374.w,
        margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top - 8),
        padding: const EdgeInsets.only(left: 40, right: 36, top: 66),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/mail_details_img.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(left: 8),
                      child: Text(
                        formatter.format(DateTime.fromMillisecondsSinceEpoch(state.bean.value?.createTime ?? 0)).substring(0,10),
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: ColorUtil.color_7C565B,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                    SizedBox(height: 15.h,),
                    Text(
                      replaceName('${state.bean.value?.content}'),
                      style: TextStyle(
                        color: ColorUtil.color_6C6058,
                        fontSize: 14.sp
                      ),
                    ),
                    SizedBox(height: 15.h,),
                    Row(
                      mainAxisAlignment: state.bean.value?.awards?.length != 3 ? MainAxisAlignment.start : MainAxisAlignment.spaceBetween,
                      children: _buildGiftItemList(state.bean.value?.awards?.length ?? 0),
                    ),
                    SizedBox(height: 15.h,),
                    Obx(() => Visibility(
                      visible: state.isShowGet.value,
                      child: Image.asset(
                        'assets/images/mail_gift_details_img1.webp',
                        width: double.infinity,
                        height: 35.w,
                        fit: BoxFit.fill,
                      ),
                    )),
                    SizedBox(height: 15.h,),
                    Visibility(
                      visible: state.bean.value?.type == 'double_vip',
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/mail_details_gift.webp',
                            width: 300.w,
                            height: 123.w,
                            fit: BoxFit.fill,
                          ),
                          SizedBox(height: 145.w,)
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 奖励Item组合
  List<Widget> _buildGiftItemList(int length) {
    List<Widget> list = [];
    for (int i = 0; i < length; i++) {
      list.add(_buildGiftItem(length,i));
    }
    return list;
  }

  /// 奖励Item
  Widget _buildGiftItem(int length,int index) {
    return Container(
      margin: EdgeInsets.only(right: length != 3 ? 64.w : 0.w),
      child: Column(
        children: [
          Container(
            width: 57.w,
            height: 52.w,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/mail_gift_details_bg.webp'),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildGiftImg(index),
              ],
            ),
          ),
          SizedBox(height: 4.w,),
          Text(
            '${state.bean.value?.awards?[index].type == 'fish'
                ? "小鱼干" : state.bean.value?.awards?[index].type == 'stone'
                ? "钻石" : state.bean.value?.awards?[index].furniture?.name ?? ''}×${
                state.bean.value?.awards?[index].count
            }',
            style: TextStyle(
              fontSize: 10.sp,
              color: ColorUtil.color_7C565B,),
          ),
        ],
      ),
    );
  }

  /// 返回奖励图片
  Widget _buildGiftImg(int index) {
    Widget imgWidget = Image.network(
      state.bean.value?.awards?[index].furniture?.popImg ?? '',
      width: 24.w,
      height: 24.w,
      fit: BoxFit.fill,
    );
    if(state.bean.value?.awards?[index].type == 'fish'){
      imgWidget = Image.asset(
        'assets/images/fish_store_img2.webp',
        width: 24.w,
        height: 24.w,
        fit: BoxFit.fill,
      );
    }else if(state.bean.value?.awards?[index].type == 'stone'){
      imgWidget = Image.asset(
        'assets/images/fish_store_img1.webp',
        width: 24.w,
        height: 24.w,
        fit: BoxFit.fill,
      );
    }
    return imgWidget;
  }

}
