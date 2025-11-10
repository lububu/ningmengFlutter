import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/bean/user_bean.dart';

import '../bean/level_up_bean.dart';
import '../constant/ColorUtil.dart';
import '../user/user_center.dart';

showIdCarDialog(int yoke, String levelName, LevelUpItem levelUpItem) {
  showDialog(
      context: Get.context!,
      barrierColor: ColorUtil.color_70A0A0A0,
      barrierDismissible: true,
      builder: (_) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Container(
                  color: Colors.transparent,
                ),
              ),
              Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: <Widget>[
                      PopScope(
                          canPop: false,
                          child: IdCarDialog(
                            yoke: yoke,
                            levelName: levelName,
                            levelUpItem: levelUpItem,
                          ))
                    ],
                  ),
                ),
              )
            ],
          ),
        );
      });
}

/// 身份证羁绊值弹窗
class IdCarDialog extends StatefulWidget {
  int yoke;
  String levelName;
  LevelUpItem levelUpItem;

  IdCarDialog(
      {required this.yoke,
      required this.levelName,
      required this.levelUpItem,
      Key? key})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _IdCarDialogState();
  }
}

class _IdCarDialogState extends State<IdCarDialog> {
  final UserManager userCenter = Get.find<UserManager>();
  List<LevelUpAwards>? awardList = [];
  var yokeProgress = 0.0;

  @override
  void initState() {
    super.initState();

    awardList = widget.levelUpItem.awards
        ?.where((item) => item.type == "fish" || item.type == "furniture")
        .toList();
    print("${awardList}");
    yokeProgress =
        userCenter.user?.yokeProgress(userCenter.state.levelUpBean) ?? 1.0;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          child: Container(
            width: 342.w,
            height: 475.h,
            padding:
                const EdgeInsets.only(left: 12, right: 20, top: 20, bottom: 24),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/idcar_dialog_bg.png'),
                fit: BoxFit.fill, // 完全填充
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [_buildPet(), _buildBondObtain()],
                ),
                _buildProgress(),
                Container(
                  margin: const EdgeInsets.only(
                      top: 24, bottom: 16, left: 20, right: 20),
                  child: Image.asset(
                    'assets/images/my_h.webp',
                    width: 285.w,
                    height: 1.h,
                    fit: BoxFit.fill,
                  ),
                ),
                _buildUnlock(),
                _buildReward()
              ],
            ),
          ),
        ),
        SizedBox(
          height: 18.h,
        ),
        GestureDetector(
          child: Image.asset(
            'assets/images/login_dialog_one_close.webp',
            fit: BoxFit.fill,
            width: 35.w,
            height: 35.w,
          ),
          onTap: () {
            Get.back();
          },
        )
      ],
    );
  }

  /// 宠物
  Widget _buildPet() {
    return Stack(
      children: [
        Container(
          width: 76.w,
          height: 86.h,
          margin: const EdgeInsets.only(left: 12, top: 12),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/idcar3.png'),
              fit: BoxFit.fill,
            ),
          ),
          child: Container(
            width: double.infinity,
            height: 74.h,
            margin:
                const EdgeInsets.only(left: 10, right: 10, top: 12, bottom: 12),
            decoration: const BoxDecoration(
              color: ColorUtil.color_FFF7E6,
              borderRadius: BorderRadius.all(Radius.circular(6)),
            ),
            child: Image.asset(
              getMikaImg(),
              width: 75.w,
              height: 75.h,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          child: Image.asset(
            'assets/images/idcar_dialog_img1.png',
            width: 56.w,
            height: 42.h,
          ),
        )
      ],
    );
  }

  /// 羁绊值获取途径
  Widget _buildBondObtain() {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(top: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Mika羁绊值获取途径',
              style: TextStyle(
                  fontSize: 16.sp,
                  color: ColorUtil.color_7C565B,
                  fontWeight: FontWeight.w700),
            ),
            Container(
              margin: const EdgeInsets.only(
                top: 18,
              ),
              child: Row(
                children: [
                  _buildBondObtainItem(false, true, "mika互动"),
                  _buildBondObtainItem(true, true, "mika清单"),
                  _buildBondObtainItem(true, true, "默契问答"),
                  _buildBondObtainItem(true, false, "记录点滴")
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 羁绊值获取途径item
  Widget _buildBondObtainItem(
      bool isShowLeftImg, bool isShowRightImg, String obtainStr) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          children: [
            isShowLeftImg
                ? Image.asset(
                    'assets/images/idcar_dialog_left.png',
                    fit: BoxFit.fill,
                    width: 14.w,
                    height: 8.h,
                  )
                : SizedBox(
                    width: 14.w,
                  ),
            Container(
              width: 20.w,
              height: 20.h,
              margin: const EdgeInsets.only(left: 4, right: 4),
              child: LottieBuilder.asset(
                "assets/lottie/heart/data.json",
                repeat: true,
              ),
            ),
            isShowRightImg
                ? Image.asset(
                    'assets/images/idcar_dialog_right.png',
                    fit: BoxFit.fill,
                    width: 14.w,
                    height: 8.h,
                  )
                : SizedBox(
                    width: 14.w,
                  ),
          ],
        ),
        SizedBox(
          height: 2.h,
        ),
        Stack(
          alignment: Alignment.topCenter,
          children: [
            Container(
              height: 10.h,
              margin: const EdgeInsets.only(top: 10),
              child: Image.asset(
                'assets/images/idcar_dialog_img2.png',
                fit: BoxFit.fill,
                width: 50.w,
                height: 12.h,
              ),
            ),
            Text(
              obtainStr,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.sp,
                color: ColorUtil.color_6C6058,
              ),
            )
          ],
        )
      ],
    );
  }

  /// 成长值
  Widget _buildProgress() {
    return Container(
      margin: const EdgeInsets.only(top: 16, left: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                height: 10.h,
                margin: const EdgeInsets.only(top: 12),
                child: Image.asset(
                  'assets/images/idcar_dialog_img2.png',
                  fit: BoxFit.fill,
                  width: 50.w,
                  height: 12.h,
                ),
              ),
              Text(
                widget.levelName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 12.sp,
                    color: ColorUtil.color_7C565B,
                    fontWeight: FontWeight.w700),
              )
            ],
          ),
          Expanded(
            child: Stack(
              children: [
                Container(
                    height: 22.h,
                    alignment: Alignment.centerLeft,
                    margin: const EdgeInsets.only(left: 8, right: 8, top: 8),
                    padding: const EdgeInsets.only(
                        left: 3, right: 3, top: 3, bottom: 3),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/idcar_dialog_jd.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    child: FractionallySizedBox(
                      widthFactor: (yokeProgress).clamp(0.0, 1.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          'assets/images/idcar_dialog_jd1.png',
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    )),
                Container(
                  height: 22.h,
                  margin: const EdgeInsets.only(left: 8, right: 8, top: 8),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/idcar_dialog_jd_fc.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                )
              ],
            ),
          ),
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                height: 10.h,
                margin: const EdgeInsets.only(top: 12),
                child: Image.asset(
                  'assets/images/idcar_dialog_img2.png',
                  fit: BoxFit.fill,
                  width: 50.w,
                  height: 12.h,
                ),
              ),
              Text(
                '下一阶段',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 12.sp,
                    color: ColorUtil.color_7C565B,
                    fontWeight: FontWeight.w700),
              )
            ],
          )
        ],
      ),
    );
  }

  /// 下一阶段解锁
  Widget _buildUnlock() {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(left: 12, top: 8),
          decoration: const BoxDecoration(
            color: ColorUtil.color_FDF3E8,
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          child: Container(
            width: double.infinity,
            height: 90.h,
            margin:
                const EdgeInsets.only(top: 30, bottom: 10, left: 10, right: 10),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            child: SizedBox(
              height: 66.h,
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 66.w,
                      height: 66.h,
                      margin: EdgeInsets.only(
                          top: 12,
                          bottom: 12,
                          left: 12,
                          right: index < 3 ? 0 : 12),
                      decoration: BoxDecoration(
                        color: index == 0
                            ? ColorUtil.color_FDF3E8
                            : ColorUtil.color_F6F3EE,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(16)),
                      ),
                      child: index == 0
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/idcar_dialog_img6.png',
                                ),
                                SizedBox(
                                  height: 2.h,
                                ),
                                Text(
                                  '解锁房间',
                                  style: TextStyle(
                                      fontSize: 10.sp,
                                      color: ColorUtil.color_6C6058),
                                )
                              ],
                            )
                          : Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.network(
                                    widget.levelUpItem.furniture![index - 1]
                                        .popImg!,
                                    width: 46.w,
                                    height: 46.h,
                                    fit: BoxFit.contain,
                                  )
                                ],
                              ),
                            ),
                    );
                  },
                  itemCount: widget.levelUpItem.furniture!.length + 1,
                ),
              ),
            ),
          ),
        ),
        Image.asset(
          'assets/images/idcar_dialog_img5.png',
          fit: BoxFit.fill,
          width: 108.w,
          height: 26.h,
        )
      ],
    );
  }

  /// 奖励
  Widget _buildReward() {
    return Container(
      margin: const EdgeInsets.only(left: 12, top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                height: 16.h,
                margin: const EdgeInsets.only(top: 8),
                child: Image.asset(
                  'assets/images/idcar_dialog_img2.png',
                  fit: BoxFit.fill,
                  width: 38.w,
                  height: 10.h,
                ),
              ),
              Text(
                '奖励',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 12.sp,
                    color: ColorUtil.color_7C565B,
                    fontWeight: FontWeight.w700),
              )
            ],
          ),
          Container(
            margin: const EdgeInsets.only(top: 18),
            width: double.infinity,
            height: 35.h,
            child: MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Container(
                    padding: const EdgeInsets.only(left: 2),
                    child: Row(
                      children: [
                        Stack(
                          alignment: Alignment.centerLeft,
                          children: [
                            Container(
                              height: 24.h,
                              padding:
                                  const EdgeInsets.only(left: 42, right: 22),
                              decoration: const BoxDecoration(
                                color: ColorUtil.color_FDF3E8,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(18)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "${awardList?[index].count}",
                                    style: TextStyle(
                                        color: ColorUtil.color_7C565B,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w700),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 28.w,
                              height: 28.h,
                              decoration: const BoxDecoration(
                                  color: ColorUtil.color_FFFBF5,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(99)),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.black12,
                                        offset: Offset(0.0, 0.0), //阴影xy轴偏移量
                                        blurRadius: 2.0, //阴影模糊程度
                                        spreadRadius: 1.4 //阴影扩散程度
                                        )
                                  ]),
                              child: awardList?[index].type == "fish"
                                  ? Image.asset(
                                      'assets/images/task_yg.png',
                                      fit: BoxFit.fill,
                                    )
                                  : Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.network(
                                            awardList?[index].furniture?.img ??
                                                "",
                                            width: 20.w,
                                            height: 20.h,
                                          )
                                        ],
                                      ),
                                    ),
                            )
                          ],
                        ),
                        SizedBox(width: 18.w)
                      ],
                    ),
                  );
                },
                itemCount: awardList?.length,
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 获取mika图片
  String getMikaImg() {
    var img = "";
    final inBaby = userCenter.user?.inBaby() == true;
    if (inBaby) {
      img = 'assets/images/idcar_mika_1.png';
    } else {
      switch (userCenter.user?.mika?.level) {
        case 1:
          img = 'assets/images/idcar_mika_2.png';
          break;
        case 2:
          img = 'assets/images/idcar_mika_3.png';
          break;
        case 3:
          img = 'assets/images/idcar_mika_4.png';
          break;
      }
    }
    return img;
  }
}
