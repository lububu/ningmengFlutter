import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mika/utils/utils.dart';

class HeadWithVip extends StatelessWidget {
  String head;
  bool isVip;
  String? errHead;
  double headSize = 58;

  HeadWithVip(
      {Key? key,
      required this.head,
      this.errHead,
      this.isVip = false,
      this.headSize = 58})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.only(left: 6.w, top: 11.w),
          child: Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(11.w),
                child: CachedNetworkImage(
                  imageUrl: head,
                  width: (headSize - 6).w,
                  height: (headSize - 6).w,
                  fit: BoxFit.fill,
                  errorWidget: (context, error, stackTrace) {
                    return Image.asset(
                        fit: BoxFit.fill,
                        width: (headSize - 6).w,
                        height: (headSize - 6).w,
                        errHead ?? assetPath("default_head_1.png"));
                  },
                ),
              ),
              Image.asset(
                assetPath("home_head_bg.png"),
                width: (headSize.w),
                height: headSize.w,
                fit: BoxFit.fill,
              ),
            ],
          ),
        ),
        if (isVip)
          Image.asset(
              width: 25.w,
              height: 25.w,
              fit: BoxFit.fill,
              assetPath("vip_crown_img.webp")),
      ],
    );
  }
}
