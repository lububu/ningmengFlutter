import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/main.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/utils.dart';
import 'package:mika/view/main/bean/store_data.dart';

import '../main/logic.dart';
import '../main/state.dart';
import '../room.dart';
import 'base_role.dart';

// 装修 家具 地毯 墙壁 木台 widget
class ImageRoleWidget extends BaseRoleWidget {
  ImageRoleWidget({
    required Furniture role,
    Room? room,
  }) : super(role: role, room: room);

  @override
  Widget buildRoleWidget() {
    return _buildRealImage();
  }

  _buildRealImage() {
    if (role.img?.startsWith("assets") == true) {
      return Image.asset(
        role.img!,
        width: role.width.w,
        height: role.height.w,
        fit: BoxFit.fill,
      );
    }
    return CachedNetworkImage(
      imageUrl: role.isClicked
          ? (role.click_img ?? (role.img ?? ""))
          : (role.img ?? ""),
      width: role.width.w,
      height: role.height.w,
      fit: BoxFit.fill,
      errorWidget: (context, error, stackTrace) {
        return SizedBox();
      },
    );
  }
}

//地板 墙壁widget
class FloorRoleWidget extends BaseRoleWidget {
  FloorRoleWidget({
    required Furniture role,
    Room? room,
  }) : super(role: role, room: room);

  @override
  Widget buildRoleWidget() {
    if (role.img?.startsWith("assets") == true) {
      return Image.asset(
        role.img!,
        width: role.width.w,
        height: role.height.w,
        fit: BoxFit.fill,
      );
    }
    return CachedNetworkImage(
      imageUrl: role.img ?? "",
      width: role.width.w,
      height: role.height.w,
      fit: BoxFit.fill,
      errorWidget: (context, error, stackTrace) {
        ///如果出错用默认图片
        return Image.asset(
          (role.type == "0")
              ? "assets/images/furniture_ground_img.png"
              : "assets/images/furniture_wall_img.png",
          width: role.width.w,
          height: role.height.w,
          fit: BoxFit.fill,
        );
      },
    );
  }
}

// mika角色 widget
class MikaRoleWidget extends BaseRoleWidget {
  final MainPageState state = Get.find<MainPageLogic>().state;

  MikaRoleWidget({
    key,
    required Furniture role,
    Room? room,
  }) : super(
          key: key,
          role: role,
          room: room,
        );

  @override
  Widget buildRoleWidget() {
    return Obx(() {
      print("mika动画${state.mikaAssets.value}");
      return Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 180.w,
            height: 180.w,
          ),
          if (state.levelUpAnimation.value && !state.showInteraction.value)
            LottieBuilder.asset("assets/lottie/canLevelUp/data.json",
                width: 180.w, height: 180.w, fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
              return const SizedBox();
            }),
          (state.mikaAssets.value.startsWith("/"))
              ? UnconstrainedBox(
                  child: LottieBuilder.file(
                    File(state.mikaAssets.value),
                    frameBuilder: (ctx, child, frame) {
                      final w = (frame?.bounds?.width ?? 375) / 3;
                      final h = (frame?.bounds?.height ?? 375) / 3;
                      return Container(
                        width: w.w,
                        height: h.w,
                        // decoration: BoxDecoration(
                        //     border: Border.all(color: Colors.red)),
                        child: child,
                      );
                    },
                    fit: BoxFit.fill,
                    errorBuilder: (context, error, stackTrace) {
                      return _buildErrorWidget(context);
                    },
                  ),
                )
              : UnconstrainedBox(
                  child: LottieBuilder.asset(state.mikaAssets.value,
                      frameBuilder: (ctx, child, frame) {
                        final w = (frame?.bounds?.width ?? 375) / 3;
                        final h = (frame?.bounds?.height ?? 375) / 3;
                        return Container(
                          width: w.w,
                          height: h.w,
                          // decoration: BoxDecoration(
                          //     border: Border.all(color: Colors.red)),
                          child: child,
                        );
                      },
                      fit: BoxFit.fill,
                      errorBuilder: (context, error, stackTrace) {
                        return _buildErrorWidget(context);
                      }),
                ),
          if (state.showInteractionChangeLottie.value)
            LottieBuilder.asset("assets/lottie/changMikaLottie/data.json",
                width: 180.w,
                height: 180.w,
                fit: BoxFit.contain,
                animate: true,
                repeat: false, errorBuilder: (context, error, stackTrace) {
              return const SizedBox();
            }),
        ],
      );
    });
  }

  Widget buildWord() {
    return Obx(() => (!state.requestInteraction.value)
        ? Container(
            decoration: BoxDecoration(
                image: DecorationImage(
                    image:
                        AssetImage(assetPath("interaction_word_bg_big.png")))),
            child: Stack(
              children: [Text(state.interactionWord.value)],
            ),
          )
        : Container(
            decoration: BoxDecoration(
                image: DecorationImage(
                    image:
                        AssetImage(assetPath("interaction_word_bg_big.png")))),
          ));
  }

  Widget _buildErrorWidget(BuildContext context) {
    //   return LottieBuilder.asset(
    //     state.currentDefaultAssets.value,
    //     frameBuilder: (ctx, child, frame) {
    //       final w = (frame?.bounds?.width ?? 375) / 3;
    //       final h = (frame?.bounds?.height ?? 375) / 3;
    //       return Container(
    //         width: w.w,
    //         height: h.w,
    //         // decoration: BoxDecoration(
    //         //     border: Border.all(color: Colors.red)),
    //         child: child,
    //       );
    //     },
    //     fit: BoxFit.fill,
    //   );
    //   return const SizedBox();
    // }

    return SizedBox();
  }
}

///邮箱
class MailRoleWidget extends BaseRoleWidget {
  MailRoleWidget({
    required Furniture role,
    Room? room,
  }) : super(
          role: role,
          room: room,
        );

  @override
  Widget buildRoleWidget() {
    return MailRole(
      role,
      key: ValueKey(identityHashCode(role)),
    );
  }
}

class MailRole extends StatefulWidget {
  Furniture role;

  MailRole(this.role, {Key? key}) : super(key: key);

  @override
  State<MailRole> createState() => _MailRoleState();
}

class _MailRoleState extends State<MailRole>
    with SingleTickerProviderStateMixin {
  StreamSubscription? _subscription;
  UserManager userManager = Get.find<UserManager>();
  late AnimationController controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 1.0, end: 1.2).animate(controller);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.only(top: 7.w),
          child: (widget.role.img?.startsWith("assets") == true)
              ? Image.asset(
                  widget.role.img!,
                  width: widget.role.width.w,
                  height: widget.role.height.w,
                  fit: BoxFit.fill,
                )
              : CachedNetworkImage(
                  imageUrl: widget.role.img ?? "",
                  width: widget.role.width.w,
                  height: widget.role.height.w,
                  fit: BoxFit.fill,
                  errorWidget: (context, url, error) => const SizedBox(),
                ),
        ),
        Obx(() => (globalStoreData.redPoint.canShowRedPoint.value &&
                (globalStoreData.redPoint.hasNewMail.value ||
                    globalStoreData.redPoint.hasNewLetter.value ||
                    globalStoreData.redPoint.hasNewPackMessage.value))
            ? Positioned(
                right: 0,
                child: AnimatedBuilder(
                    animation: _animation,
                    builder: (context, child) {
                      return Transform.scale(
                        alignment: Alignment.bottomLeft,
                        scale: _animation.value,
                        child: Image.asset(
                            width: 22.w,
                            height: 22.w,
                            fit: BoxFit.fill,
                            assetPath("main_red_point.png")),
                      );
                    }))
            : const SizedBox())
      ],
    );
  }
}
