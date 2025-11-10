import 'dart:io';

import 'package:crop/crop.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';

import '../../core/widget/appbar/my_appbar.dart';
import 'img_crop_logic.dart';
import 'img_crop_state.dart';

/// 修改头像裁剪
class ImgCropPage extends StatelessWidget {
  ImgCropPage({Key? key}) : super(key: key);

  final ImgCropLogic logic = Get.put(ImgCropLogic());
  final ImgCropState state = Get.find<ImgCropLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          MyAppBar(
            context,
            true,
            title: '',
            rightType: 2,
            paddingTop: MediaQuery.of(context).padding.top,
            bgColor: ColorUtil.color_90A0A0A0,
            rightImg: 'assets/images/crop_right_img.png',
            onRightClick: (){
              logic.crop();
            },
          ),
          Expanded(
            child: Crop(
              controller: state.cropController,
              interactive: false,
              child: Image.file(
                File(state.imgPath.value),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            width: double.infinity,
            height: 100.h,
            color: ColorUtil.color_90A0A0A0,
          )
        ],
      ),
    );
  }
}
