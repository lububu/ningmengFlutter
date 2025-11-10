import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

import '../constant/ColorUtil.dart';
import '../core/utils/my_toast_util.dart';
import '../net/api.dart';
import '../utils/Analytics.dart';
import '../utils/report_utils.dart';
import '../utils/text_input_limit.dart';

showExchangeDialog(BuildContext context, Function onConfirm) {
  showDialog(
      context: context,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: false,
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  PopScope(
                      canPop: false,
                      child: ExchangeDialog(onConfirm: onConfirm))
                ],
              ),
            ),
          ),
        );
      });
}

/// 兑换码弹窗
class ExchangeDialog extends StatefulWidget {
  Function onConfirm;

  ExchangeDialog({required this.onConfirm, Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _ExchangeDialogState(onConfirm: onConfirm);
  }
}

class _ExchangeDialogState extends State<ExchangeDialog> {
  Function onConfirm;

  final FocusNode _focusNode = FocusNode();
  final TextEditingController _controller = TextEditingController();

  var isInput = false;

  _ExchangeDialogState({required this.onConfirm});

  @override
  void initState() {
    super.initState();
    ssReportSSEEvent("cdkey_page_im");
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          margin: const EdgeInsets.only(left: 34, right: 34),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 72),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(bottom: 40),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage('assets/images/login_dialog_one_bg.webp'),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(
                                    top: 54, bottom: 4, left: 48, right: 48),
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        'assets/images/exchange_input.webp'),
                                    fit: BoxFit.fill, // 完全填充
                                  ),
                                ),
                                padding:
                                    const EdgeInsets.only(left: 18, right: 18),
                                child: TextField(
                                  focusNode: _focusNode,
                                  controller: _controller,
                                  cursorColor: ColorUtil.color_F8CC84,
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      color: ColorUtil.color_7D565B,
                                      fontWeight: FontWeight.w600),
                                  decoration: InputDecoration(
                                    hintText: "请输入兑换码喵～",
                                    hintStyle: TextStyle(
                                        fontSize: 14.sp,
                                        color: ColorUtil.color_C4ABAD,
                                        fontWeight: FontWeight.w600),
                                    border: InputBorder.none,
                                  ),
                                  inputFormatters: [LengthFormatter(20)],
                                  onChanged: (value) {
                                    setState(() {
                                      if (value.isNotEmpty) {
                                        isInput = true;
                                      } else {
                                        isInput = false;
                                      }
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 30.h,
                          ),
                          GestureDetector(
                            child: Container(
                              width: 182.w,
                              height: 44.h,
                              decoration: BoxDecoration(
                                color: isInput
                                    ? ColorUtil.color_FEDC9A
                                    : ColorUtil.color_F2ECE2,
                                borderRadius: BorderRadius.circular(22),
                                image: const DecorationImage(
                                  image: AssetImage(
                                      'assets/images/exchange_btn.webp'),
                                  fit: BoxFit.fill,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '确认',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: ColorUtil.color_7D565B,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ),
                            onTap: () {
                              if (isInput) {
                                doHttpExchange();
                              }
                            },
                          )
                        ],
                      ),
                      Positioned(
                        right: 0,
                        child: Container(
                          margin: const EdgeInsets.only(right: 10, top: 10),
                          child: GestureDetector(
                            child: Image.asset(
                              'assets/images/login_dialog_one_close.webp',
                              fit: BoxFit.fill,
                              width: 35.w,
                              height: 35.w,
                            ),
                            onTap: () {
                              Get.back();
                            },
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                child: Image.asset(
                  'assets/images/mine_dh_img.webp',
                  fit: BoxFit.fill,
                  width: 103.w,
                  height: 103.w,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // 兑换
  doHttpExchange() {
    //截断前面20位
    final text = _controller.text.toString();
    var lastText = text;
    if (text.characters.length > 20) {
      lastText = text.substring(0, 20);
    }
    Api.post((client) {
      return client.exchangeRedemptionCode(lastText);
    }).then((value) {
      ssReportSSEEvent("cdkey_suc",parameters: {"cdkey":lastText});
      reportAwardsFish("兑换码", value?.awards);
      reportAwardFurniture("兑换码", value?.awards);
      Get.back();
      onConfirm(value?.awards);
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
