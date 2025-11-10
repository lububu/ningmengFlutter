import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

/// 下拉刷新头部动画
Widget HeaderLoadingWidget(){
  return SizedBox(
    width: 45.w,
    height: 45.w,
    child: Lottie.asset('assets/lottie/refresher/header/data.json'),
  );
}