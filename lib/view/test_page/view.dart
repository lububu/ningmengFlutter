import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'logic.dart';

class TestPagePage extends StatelessWidget {
  TestPagePage({Key? key}) : super(key: key);

  final TestPageLogic logic = Get.put(TestPageLogic());
  var showMask = false.obs;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Align(
            alignment: Alignment.center,
            child: SizedBox(
                width: 200.w,
                height: 200.h,
                child: GestureDetector(
                  onPanDown: (_) {
                    print("onTapDown");
                    showMask.value = true;
                  },
                  onPanEnd: (_) {
                    print("onTapUp");
                    showMask.value = false;
                  },
                  onPanUpdate: (DragUpdateDetails details) {
                    print("onPanUpdate:${details.localPosition.toString()}");
                  },
                  onPanCancel: () {
                    print("onPanCancel");
                  },
                  child: Container(
                    color: Colors.red,
                  ),
                ))),
        Obx(() {
          if (showMask.value) {
            return Container(
              color: Colors.black.withOpacity(0.5),
            );
          } else {
            return SizedBox();
          }
        })
      ],
    );
  }
}
