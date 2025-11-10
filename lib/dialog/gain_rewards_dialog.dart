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
import '../route/Routes.dart';
import '../user/user_center.dart';

showGainRewardsDialog(Awards award, {bool isTo = true, Function(String? msg)? endAction}) {
  showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: false,
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: PopScope(canPop: true, child: GainRewardsDialog(award,isTo)),
        );
      }).then((onValue) {
    endAction?.call(onValue);
  });
}

/// 获取奖励弹窗（飞到右上角）
class GainRewardsDialog extends StatefulWidget {
  Awards award;
  bool isTo;

  GainRewardsDialog(this.award, this.isTo,{super.key});

  @override
  _GainRewardsDialogState createState() => _GainRewardsDialogState();
}

class _GainRewardsDialogState extends State<GainRewardsDialog>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _positionAnimation;
  late Animation<double> _scaleAnimation;

  final UserManager _userManager = Get.find<UserManager>();

  // 鱼干是否显示
  var isShow = true;

  // 背景和按钮和标题是否显示
  var isBgToBtnShowToTitle = true;

  // 已有的鱼干数量
  var haveFishNumber = 0;
  // 已有的钻石数量
  var haveDiamondNumber = 0;

  // 增加的鱼干数量
  var addFishNumber = 0;
  // 增加的钻石数量
  var addDiamondNumber = 0;

  var img = "";
  var title = "";

  // 目标容器尺寸和位置（鱼干）
  final GlobalKey _targetFishKey = GlobalKey();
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
    haveFishNumber = globalStoreData.fishCount.value;
    haveDiamondNumber = globalStoreData.mProperty.value!.stones!; // 假设钻石数量存储在diamondCount中

    if (widget.award.type == "fish") {
      title = "获得：小鱼干x${widget.award.count ?? 0}";
      img = "";
      addFishNumber = widget.award.count ?? 0;
    } else if (widget.award.type == "stone") {
      title = "获得：钻石x${widget.award.count ?? 0}";
      img = "";
      addDiamondNumber = widget.award.count ?? 0;
    } else if (widget.award.type == "furniture") {
      title = "新的${widget.award.furniture?.name ?? ""}x${widget.award.count ?? 0}";
      img = widget.award.furniture?.img ?? "";
    } else if (widget.award.type == "coupon") {
      title = "获得${widget.award.couponName ?? ""}x${widget.award.count ?? 0}";
      img = widget.award.couponImg ?? "";
    } else if (widget.award.type == "adCoupon" || widget.award.type == "ad_coupon") {
      title = "获得免广告券x${widget.award.count ?? 0}";
      img = "";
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
    if (widget.award.type == "fish") {
      targetKey = _targetFishKey;
    } else if (widget.award.type == "stone") {
      targetKey = _targetDiamondKey;
    } else {
      // 家具类型不需要动画
      return;
    }

    // 获取目标容器的全局坐标
    final RenderBox targetBox =
    targetKey.currentContext?.findRenderObject() as RenderBox;
    _targetPosition = targetBox.localToGlobal(Offset.zero);

    // 获取需要飞跃container初始中心点坐标
    final Size screenSize = MediaQuery.of(context).size;
    _initialPosition = Offset(
      screenSize.width / 2 - 20, // 假设container宽60，中心点需偏移20
      screenSize.height / 2 - 0, // 假设container高60，中心点需偏移0
    );

    // 更新动画偏移量（从初始中心到目标位置）
    _positionAnimation = Tween<Offset>(
      begin: Offset.zero, // 初始位置已在Stack中居中
      end: _targetPosition! - _initialPosition!,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  Future<void> _startAnimation(BuildContext context) async {
    if (!_controller.isAnimating) {
      // 确保目标容器已完成布局
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        _calculatePositions(context);
        if (widget.award.type == "fish" || widget.award.type == "stone") {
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
              _buildGameCurrency(), // 鱼干
              SizedBox(width: 6.w),
              _buildDiamondCurrency() // 钻石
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
                if (widget.award.type == "fish" || widget.award.type == "stone") {
                  _startAnimation(context);
                } else {
                  setState(() {
                    isShow = false;
                  });
                  _playSound('audio/furniture/furniture.mp3');
                  Future.delayed(const Duration(milliseconds: 500), () {
                    Get.back();
                  });
                }
                setState(() {
                  isBgToBtnShowToTitle = false;

                  if (widget.award.type == "fish") {
                    // 更新鱼干
                    haveFishNumber = haveFishNumber + addFishNumber;
                    _userManager.modifyFish(haveFishNumber);
                    MessageManager.syncStatusMessage(
                      MessageManager.MESSAGE_FRESH_FISH_COUNT,
                      extData: {"fishCount": haveFishNumber},
                    );
                  } else if (widget.award.type == "stone") {
                    haveDiamondNumber = haveDiamondNumber + addDiamondNumber;
                    // 更新钻石
                  }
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
    } else if (widget.award.type == "fish") {
      return Image.asset(
        'assets/images/task_yg.png',
        width: 90.w,
        height: 90.w,
        fit: BoxFit.fill,
      );
    } else if (widget.award.type == "stone") {
      return Image.asset(
        'assets/images/gain_rewards_dialog_diamond.webp', // 钻石图标路径
        width: 70.w,
        height: 70.w,
        fit: BoxFit.fill,
      );
    } else if(widget.award.type == "adCoupon" || widget.award.type == "ad_coupon"){
      return Image.asset(
        'assets/images/package_ad_icon.webp', // 免广告券图标路径
        width: 70.w,
        height: 70.w,
        fit: BoxFit.fill,
      );
    } else{
      return Container(); // 默认返回空容器
    }
  }

  /// 游戏币（鱼干）
  Widget _buildGameCurrency() {
    return GestureDetector(
      child: Container(
        key: _targetFishKey,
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
                  width: 2.w, // 边框宽度
                ),
                borderRadius: const BorderRadius.all(Radius.circular(18)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RollingText(
                    num: haveFishNumber,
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
                  width: 2.w, // 边框宽度
                ),
                borderRadius: const BorderRadius.all(Radius.circular(99)),
              ),
              child: Image.asset(
                'assets/images/task_yg.png',
                fit: BoxFit.fill,
              ),
            )
          ],
        ),
      ),
      onTap: (){
        if(widget.isTo){
          Get.toNamed(Routes.fishStore, preventDuplicates: false, arguments: {"entranceName": "小鱼干领取弹窗"});
        }
      },
    );
  }

  /// 游戏币（钻石）
  Widget _buildDiamondCurrency() {
    return GestureDetector(
      child: Container(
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
                  width: 2.w, // 边框宽度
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
                  width: 2.w, // 边框宽度
                ),
                borderRadius: const BorderRadius.all(Radius.circular(99)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/fish_store_img1.webp', // 钻石图标路径
                    fit: BoxFit.fill,
                    width: 24.w,
                    height: 24.w,
                  )
                ],
              ),
            )
          ],
        ),
      ),
      onTap: (){
        if(widget.isTo){
          Get.toNamed(Routes.fishStore, preventDuplicates: false, arguments: {"index": 1, "entranceName": "小鱼干领取弹窗"});
        }
      },
    );
  }
}