import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 领取图标晃动动画
class IllustratedGuideGetIcon extends StatefulWidget {
  const IllustratedGuideGetIcon({Key? key}) : super(key: key);

  @override
  _IllustratedGuideGetIconState createState() => _IllustratedGuideGetIconState();
}

class _IllustratedGuideGetIconState extends State<IllustratedGuideGetIcon> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: -0.1, end: 0.1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.rotate(
          angle: _animation.value,
          child: child,
        );
      },
      child: Image.asset(
        'assets/images/illustrated_guide_dialog_item_lingqu.webp',
        width: 19.w,
        height: 20.w,
        fit: BoxFit.fill,
      ),
    );
  }
}