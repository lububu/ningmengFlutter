import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import '../../../../constant/ColorUtil.dart';

/// 倒计时
class CountDownWidget extends StatefulWidget {

  final Function() onEnd;
  final startTime;
  final endTime;

  const CountDownWidget({super.key, required this.startTime, required this.endTime, required this.onEnd});

  @override
  _CountDownWidgetState createState() => _CountDownWidgetState();
}

class _CountDownWidgetState extends State<CountDownWidget> {
  Duration _remainingTime = const Duration(seconds: 0);
  late Timer _timer;
  bool _isInitialized = false; // 初始化标志

  @override
  void initState() {
    super.initState();
    _calculateInitialDuration(); //初始计算
    _startCountdown();
  }

  // 计算初始时间差
  void _calculateInitialDuration() {
    final startTime = Jiffy.parse(
      widget.startTime,
      pattern: "yyyy-MM-dd HH:mm:ss",
    );
    final endTime = Jiffy.parse(
      widget.endTime,
      pattern: "yyyy-MM-dd HH:mm:ss",
    );

    if (_isInitialized) return;

    final totalSeconds = endTime.diff(startTime, unit: Unit.second);
    if (totalSeconds > 0) {
      setState(() {
        _remainingTime = Duration(seconds: totalSeconds.toInt());
        _isInitialized = true;
      });
    }
  }

  // 初始化倒计时
  void _startCountdown() {
    if (!_isInitialized) _calculateInitialDuration();

    // 解析目标时间和起始时间
    final startTime = Jiffy.parse(
      widget.startTime,
      pattern: "yyyy-MM-dd HH:mm:ss",
    );
    final endTime = Jiffy.parse(
      widget.endTime,
      pattern: "yyyy-MM-dd HH:mm:ss",
    );

    // 计算初始时间差（秒）
    var totalSeconds = endTime.diff(startTime, unit: Unit.second);

    // 每秒更新一次
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (totalSeconds > 0) {
        setState(() {
          totalSeconds--;
          _remainingTime = Duration(seconds: totalSeconds.toInt());
        });
      } else {
        widget.onEnd();
        _timer.cancel();
      }
    });
  }

  // 格式化时间为 HH:mm:ss
  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(duration.inHours)} : "
        "${twoDigits(duration.inMinutes.remainder(60))} : "
        "${twoDigits(duration.inSeconds.remainder(60))}";
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 352.w,
      height: 200.h,
      margin: const EdgeInsets.only(top: 30, left: 14, right: 14),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/day_hava_img1.png'),
          fit: BoxFit.fill,
        ),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 12.h,
          ),
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Image.asset(
                'assets/images/day_hava_img2.png',
                width: 188.w,
                height: 18.h,
                fit: BoxFit.fill,
              ),
              // 移除空值判断，直接显示格式化时间
              Text(
                _formatDuration(_remainingTime),
                style: TextStyle(
                    fontSize: 30.sp,
                    color: ColorUtil.color_845D5B,
                    fontWeight: FontWeight.w700),
              )
            ],
          ),
          SizedBox(
            height: 24.h,
          ),
          Text(
            '倒计时结束后解锁新问答哟',
            style: TextStyle(
                fontSize: 12.sp,
                color: ColorUtil.color_845D5B,
                fontWeight: FontWeight.w700),
          )
        ],
      ),
    );
  }
}