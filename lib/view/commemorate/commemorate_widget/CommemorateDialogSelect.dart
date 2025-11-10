import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/constant/ColorUtil.dart';

//纪念日选择弹窗
class CommemorateDialogSelect extends StatelessWidget {
  final bool? isCertificate;
  final Function()? editFun;
  final Function()? deleteFun;

  CommemorateDialogSelect({this.isCertificate, this.editFun, this.deleteFun});

  @override
  Widget build(BuildContext context) {
    return CommemorateDialogWidget(
      isCertificate: isCertificate,
      editFun: editFun,
      deleteFun: deleteFun,
    );
  }
}

class CommemorateDialogWidget extends StatefulWidget {
  final bool? isCertificate;
  final Function()? editFun;
  final Function()? deleteFun;

  const CommemorateDialogWidget(
      {super.key, this.isCertificate, this.editFun, this.deleteFun});

  @override
  State<StatefulWidget> createState() {
    return CommemorateDialogState();
  }
}

class CommemorateDialogState extends State<CommemorateDialogWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.only(right: 250.w),
            child: Image.asset('assets/images/commemorate_dialog_egg_img.png'),
          ),
          Container(
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/login_phone_dialog_bg.png"),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {
                    Get.back(); // 关闭弹窗
                    widget.editFun?.call();
                  },
                  child: Container(
                    alignment: Alignment.center,
                    height: 78,
                    child: const Text(
                      "编辑",
                      style: TextStyle(
                          fontSize: 18,
                          color: ColorUtil.color_7C565B,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                Visibility(
                  visible: widget.isCertificate == false,
                  child: Container(
                    alignment: Alignment.center,
                    height: 1,
                    margin: EdgeInsets.fromLTRB(50.w, 0, 50.w, 0),
                    decoration: const BoxDecoration(
                      color: Color(0xffD6D6D6),
                    ),
                  ),
                ),
                Visibility(
                  visible: widget.isCertificate == false,
                  child: GestureDetector(
                    onTap: () {
                      Get.back(); // 关闭弹窗
                      widget.deleteFun?.call();
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 78,
                      child: const Text(
                        "删除",
                        style: TextStyle(
                            fontSize: 18,
                            color: ColorUtil.color_7C565B,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 30,
          ),
          Container(
            padding: EdgeInsets.only(left: 10.w, right: 10.w),
            child: GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('assets/images/jc_not.webp'),
                      centerSlice: Rect.fromLTRB(30, 20, 31, 40),
                      fit: BoxFit.fill),
                ),
                height: 56.h,
                child: const Text(
                  "取消",
                  style: TextStyle(
                      fontSize: 18,
                      color: ColorUtil.color_7C565B,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
          Container(
            height: 40,
          ),
        ],
      ),
    );
  }
}
