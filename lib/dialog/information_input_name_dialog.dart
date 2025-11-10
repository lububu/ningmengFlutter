import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/datetime_picker/date_format.dart';

import '../constant/ColorUtil.dart';
import '../utils/text_input_limit.dart';

/// 输入昵称弹窗
class InformationInputNameDialog extends StatefulWidget {
  /// 传进来的默认昵称
  String defaultName;

  /// 默认提示信息
  String hintText;

  Function onConfirm;

  InformationInputNameDialog(
      {required this.defaultName, required this.onConfirm, this.hintText = "登录平台昵称", Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _InformationInputNameDialog();
  }
}

class _InformationInputNameDialog extends State<InformationInputNameDialog> {
  late TextEditingController _inputNameController;
  var nameLength = 0;

  @override
  void initState() {
    super.initState();
    _inputNameController = TextEditingController(text: widget.defaultName);
    if (_inputNameController.text.isNotEmpty) {
      nameLength = _inputNameController.text.characters.length;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          alignment: Alignment.centerLeft,
          margin: const EdgeInsets.only(left: 48, bottom: 4),
          child: Image.asset(
            'assets/images/information_dialog_img.png',
          ),
        ),
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/login_dialog_one_bg.webp'),
              fit: BoxFit.fill, // 完全填充
            ),
          ),
          padding: const EdgeInsets.all(30),
          margin: const EdgeInsets.only(left: 35, right: 35),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 52.h,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                          'assets/images/login_phone_dialog_input.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  margin: const EdgeInsets.only(top: 54, bottom: 20),
                  padding: const EdgeInsets.only(left: 12, right: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _inputNameController,
                          cursorColor: ColorUtil.color_F3A2CC,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: ColorUtil.color_7C565B,
                          ),
                          decoration: InputDecoration(
                            hintText: widget.hintText,
                            hintStyle: TextStyle(
                                fontSize: 14.sp,
                                color: ColorUtil.color_C4ACAD,
                                fontWeight: FontWeight.w600),
                            border: InputBorder.none,
                          ),
                          inputFormatters: <TextInputFormatter>[
                            LengthFormatter(6)
                          ],
                          onChanged: (value) {
                            setState(() {
                              if (value.isNotEmpty) {
                                nameLength = value.characters.length;
                              } else {
                                nameLength = 0;
                              }
                            });
                          },
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Text(
                        '$nameLength',
                        style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'jcytFont',
                            decoration: TextDecoration.none,
                            color: ColorUtil.color_C4ACAD),
                      ),
                      Text(
                        '/6',
                        style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'jcytFont',
                            decoration: TextDecoration.none,
                            color: ColorUtil.color_C4ACAD),
                      )
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 30),
                  child: GestureDetector(
                    child: Container(
                      width: 180.w,
                      height: 44.h,
                      margin: const EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: nameLength == 0
                              ? const AssetImage('assets/images/jzyb_n.png')
                              : const AssetImage('assets/images/jzyb_y.png'),
                          fit: BoxFit.fill,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '就这样吧',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: nameLength == 0
                              ? ColorUtil.color_507C565B
                              : ColorUtil.color_7C565B,
                          fontWeight: FontWeight.w700,
                          decoration: TextDecoration.none,
                          fontFamily: 'jcytFont',
                        ),
                      ),
                    ),
                    onTap: () {
                      //截断前面6位
                      if (_inputNameController.text.characters.length > 6) {
                        _inputNameController.text = _inputNameController.text.substring(0, 6);
                      }

                      if (_inputNameController.text.isNotEmpty) {
                        Get.back();
                        widget.onConfirm(_inputNameController.text);
                      } else {
                        switch(widget.hintText){
                          case '登录平台昵称':
                            MyToastUtil.showFormalToast('请输入你的昵称～');
                            break;
                          case 'Mika对你的称呼':
                            MyToastUtil.showFormalToast('请输入Mika对你的称呼～');
                            break;
                          case 'Mika对Ta的称呼':
                            MyToastUtil.showFormalToast('请输入Mika对Ta的称呼～');
                        }
                      }
                    },
                  ),
                )
              ],
            ),
          ),
        ),
        GestureDetector(
          child: Container(
            width: 80.w,
            alignment: Alignment.center,
            color: Colors.transparent,
            padding: const EdgeInsets.only(top: 10, bottom: 10),
            child: Image.asset(
              'assets/images/login_phone_dialog_close.png',
            ),
          ),
          onTap: () {
            Get.back();
          },
        )
      ],
    );
  }
}
