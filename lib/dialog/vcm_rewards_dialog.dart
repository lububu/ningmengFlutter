import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/sign_contract_result.dart';
import 'package:mika/main.dart';

import '../constant/ColorUtil.dart';
import '../core/utils/my_sp_util.dart';
import '../core/widget/gain_rewards/number_bounce_counter.dart';
import '../message/message_manager.dart';
import '../user/user_center.dart';

showVcmRewardsDialog(Awards award, int couponNumber, {Function(String? msg)? endAction}) {
  showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: false,
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: PopScope(canPop: true, child: VcmRewardsDialog(award, couponNumber)),
        );
      }).then((onValue) {
    endAction?.call(onValue);
  });
}

/// 获取奖励弹窗（飞到右上角）
class VcmRewardsDialog extends StatefulWidget {
  Awards award;
  int couponNumber;

  VcmRewardsDialog(this.award, this.couponNumber, {super.key});

  @override
  _VcmRewardsDialogState createState() => _VcmRewardsDialogState();
}

class _VcmRewardsDialogState extends State<VcmRewardsDialog>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _positionAnimation;
  late Animation<double> _scaleAnimation;

  final UserManager _userManager = Get.find<UserManager>();

  // 图纸是否显示
  var isShow = true;

  // 背景和按钮和标题是否显示
  var isBgToBtnShowToTitle = true;

  // 已有的图纸数量
  var haveCouponNumber = 0;
  // 已有的钻石数量
  var haveDiamondNumber = 0;

  // 增加的图纸数量
  var addCouponNumber = 0;
  // 增加的钻石数量
  var addDiamondNumber = 0;

  var img = "";
  var title = "";

  // 目标容器尺寸和位置（图纸）
  final GlobalKey _targetCouponKey = GlobalKey();
  // 目标容器尺寸和位置（钻石）
  final GlobalKey _targetDiamondKey = GlobalKey();

  Offset? _targetPosition;
  Offset? _initialPosition;

  late AnimationController _scaleBgController;
  late Animation<double> _scaleBgAnimation;
  late bool openSound;

  final AudioPlayer _soundPlayer = AudioPlayer(); // 专用于音效

  @override
  void initState() {
    super.initState();
    haveDiamondNumber = globalStoreData.mProperty.value!.stones!;
    haveCouponNumber = widget.couponNumber;

    if (widget.award.type == "coupon") {
      title = "获得${widget.award.couponName ?? ""}x${widget.award.count ?? 0}";
      img = widget.award.couponImg ?? "";
      addCouponNumber = widget.award.count ?? 0;
    } else if (widget.award.type == "stone") {
      title = "获得：钻石x${widget.award.count ?? 0}";
      img = "";
      addDiamondNumber = widget.award.count ?? 0;
    }

    _initializeSoundPlayer();
    _playSound('audio/showReward/showReward.mp3');

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          isShow = false;
        });
        Future.delayed(const Duration(milliseconds: 500), () {
          Get.back();
        });
      }
    });

    // 初始化动画参数（后续动态更新）
    _positionAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _scaleBgController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800), // 单程动画时长
    )..repeat(reverse: true); // 正播完后自动反向播放

    _scaleBgAnimation = Tween<double>(begin: 0.6, end: 0.7).animate(
      CurvedAnimation(
        parent: _scaleBgController,
        curve: Curves.easeInOut, // 平滑过渡曲线
      ),
    );
  }

  _playSound(String path) {
    if (!MySPUtil.get("is_music_sound")) {
      return;
    }
    _soundPlayer.setReleaseMode(ReleaseMode.release);
    try {
      _soundPlayer.play(AssetSource(path));
    } catch (e) {
      print('播放失败: $e');
    }
  }

  // 计算目标位置和初始位置
  void _calculatePositions(BuildContext context) {
    // 根据奖励类型选择目标容器
    GlobalKey targetKey;
    if (widget.award.type == "coupon") {
      targetKey = _targetCouponKey;
    } else if (widget.award.type == "stone") {
      targetKey = _targetDiamondKey;
    } else {
      return;
    }

    // 获取目标容器的全局坐标
    final RenderBox targetBox =
    targetKey.currentContext?.findRenderObject() as RenderBox;
    _targetPosition = targetBox.localToGlobal(Offset.zero);

    // 获取需要飞跃container初始中心点坐标
    final Size screenSize = MediaQuery.of(context).size;
    _initialPosition = Offset(
      screenSize.width / 2 - 20,
      screenSize.height / 2 - 0,
    );

    // 更新动画偏移量（从初始中心到目标位置）
    _positionAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: _targetPosition! - _initialPosition!,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  Future<void> _startAnimation(BuildContext context) async {
    if (!_controller.isAnimating) {
      // 确保目标容器已完成布局
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        _calculatePositions(context);
        if (widget.award.type == "coupon") {
          _playSound('audio/furniture/furniture.mp3');
        }else if(widget.award.type == "stone"){
          _playSound('audio/reward/reward.mp3');
        }
        _controller.forward();
      });
    }
  }

  void _initializeSoundPlayer() {
    _soundPlayer.setAudioContext(AudioContext(
      iOS: AudioContextIOS(
        category: AVAudioSessionCategory.playback,
      ),
      android: const AudioContextAndroid(
        contentType: AndroidContentType.sonification,
        usageType: AndroidUsageType.media,
        audioFocus: AndroidAudioFocus.none,
      ),
    ));
  }

  @override
  void dispose() {
    _scaleBgController.dispose();
    _controller.dispose();
    _soundPlayer.stop();
    _soundPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // 目标容器（右上角）
        Positioned(
          right: 20,
          top: 20,
          child: Row(
            children: [
              _buildDiamondCurrency(), // 钻石
              SizedBox(width: 6.w),
              _buildCouponCurrency(), // 图纸
            ],
          ),
        ),

        Visibility(
          visible: isBgToBtnShowToTitle,
          child: AnimatedBuilder(
            animation: _scaleBgAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleBgAnimation.value,
                child: Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/gain_bg.png'),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // 动画图片（初始居中）
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.translate(
              offset: _positionAnimation.value,
              child: Transform.scale(
                scale: _scaleAnimation.value,
                child: Center(
                  child: Visibility(
                    visible: isShow,
                    child: _getRewardImage(),
                  ),
                ),
              ),
            );
          },
        ),

        Positioned(
          bottom: 210.h,
          child: Visibility(
            visible: isBgToBtnShowToTitle,
            child: GestureDetector(
              child: Image.asset(
                'assets/images/gain_btn.png',
                width: 90.w,
                height: 36.h,
                fit: BoxFit.fill,
              ),
              onTap: () {
                if (widget.award.type == "coupon" || widget.award.type == "stone") {
                  _startAnimation(context);
                } else {
                  setState(() {
                    isShow = false;
                  });
                  _playSound('audio/reward/reward.mp3');
                  Future.delayed(const Duration(milliseconds: 500), () {
                    Get.back();
                  });
                }
                setState(() {
                  isBgToBtnShowToTitle = false;

                  haveCouponNumber = haveCouponNumber + addCouponNumber;
                });
              },
            ),
          ),
        ),

        Positioned(
          bottom: 538.h,
          child: Visibility(
            visible: isBgToBtnShowToTitle,
            child: Text(
              title,
              style: TextStyle(color: Colors.white, fontSize: 15.sp),
            ),
          ),
        )
      ],
    );
  }

  /// 根据奖励类型获取对应的图片
  Widget _getRewardImage() {
    if (img.isNotEmpty) {
      return Image.network(
        img,
        width: 90.w,
        height: 90.w,
      );
    } if (widget.award.type == "stone") {
      return Image.asset(
        'assets/images/gain_rewards_dialog_diamond.webp',
        width: 70.w,
        height: 70.w,
        fit: BoxFit.fill,
      );
    } else {
      return Container();
    }
  }

  /// 图纸显示
  Widget _buildCouponCurrency() {
    return Container(
      key: _targetCouponKey,
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Container(
            height: 32.w,
            margin: EdgeInsets.only(left: 4.w),
            padding: EdgeInsets.only(left: 40.w, right: 8.w),
            decoration: BoxDecoration(
              color: ColorUtil.color_FFFBF5,
              border: Border.all(
                color: ColorUtil.color_7C565B,
                width: 2.w,
              ),
              borderRadius: const BorderRadius.all(Radius.circular(18)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                RollingText(
                  num: haveCouponNumber,
                ),
                SizedBox(
                  width: 6.w,
                ),
                Image.asset(
                  'assets/images/task_add.png',
                  fit: BoxFit.fill,
                )
              ],
            ),
          ),
          Container(
            width: 42.w,
            height: 42.w,
            decoration: BoxDecoration(
              color: ColorUtil.color_FFFBF5,
              border: Border.all(
                color: ColorUtil.color_7C565B,
                width: 2.w,
              ),
              borderRadius: const BorderRadius.all(Radius.circular(99)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  img,
                  fit: BoxFit.fill,
                  width: 24.w,
                  height: 24.w,
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 游戏币（钻石）
  Widget _buildDiamondCurrency() {
    return Container(
      key: _targetDiamondKey,
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Container(
            height: 32.w,
            margin: EdgeInsets.only(left: 4.w),
            padding: EdgeInsets.only(left: 40.w, right: 8.w),
            decoration: BoxDecoration(
              color: ColorUtil.color_FFFBF5,
              border: Border.all(
                color: ColorUtil.color_7C565B,
                width: 2.w,
              ),
              borderRadius: const BorderRadius.all(Radius.circular(18)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                RollingText(
                  num: haveDiamondNumber,
                ),
                SizedBox(
                  width: 6.w,
                ),
                Image.asset(
                  'assets/images/task_add.png',
                  fit: BoxFit.fill,
                )
              ],
            ),
          ),
          Container(
            width: 42.w,
            height: 42.w,
            decoration: BoxDecoration(
              color: ColorUtil.color_FFFBF5,
              border: Border.all(
                color: ColorUtil.color_7C565B,
                width: 2.w,
              ),
              borderRadius: const BorderRadius.all(Radius.circular(99)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/fish_store_img1.webp',
                  fit: BoxFit.fill,
                  width: 24.w,
                  height: 24.w,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}