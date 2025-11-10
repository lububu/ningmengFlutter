import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constant/ColorUtil.dart';

/// 动画图标组件 - 更流畅的放大渐显效果
class ScaleAnimatedIcon extends StatelessWidget {
  final double animation; // 0.0 到 1.0 的进度
  final String asset;
  final String label;

  const ScaleAnimatedIcon({
    Key? key,
    required this.animation,
    required this.asset,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 自定义的弹性曲线，先快后慢的自然效果
    final customCurve = CurvedAnimation(
      parent: AlwaysStoppedAnimation(animation),
      curve: const Interval(0, 1, curve: Curves.easeOutBack),
    );

    final curvedValue = customCurve.value;

    // 缩放效果：从小变大（从0.0倍放大到1.0倍）
    final scale = curvedValue;

    // 不透明度：从完全透明到完全不透明
    final opacity = curvedValue;

    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        alignment: Alignment.center, // 从中心点缩放
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(asset),
            SizedBox(height: 10.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                color: ColorUtil.color_908585,
              ),
            ),
          ],
        ),
      ),
    );
  }
}