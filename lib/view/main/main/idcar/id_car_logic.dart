import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';

import '../../../../dialog/grow_footprint_dialog.dart';
import '../../../../dialog/id_car_dialog.dart';
import '../../../../net/api.dart';
import '../../../../route/Routes.dart';
import '../../../../user/user_center.dart';
import 'id_car_state.dart';

class IdCarLogic extends GetxController {
  final IdCarState state = IdCarState();

  final UserManager userCenter = Get.find<UserManager>();
  var inBaby;

  @override
  Future<void> onInit() async {
    super.onInit();

    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;

    state.levelUpBean.value = globalStoreData.mUserInfoState.levelUpBean;
    inBaby = userCenter.user?.inBaby() == true;
    state.yokeProgress.value = userCenter.user?.yokeProgress(globalStoreData.mUserInfoState.levelUpBean) ?? 1.0;

    final resultTales = await Api.post((client) => client.newMikaTales());
    final resultFootSteps = await Api.post((client) => client.newFootsteps());
    globalStoreData.unreadFootstepNum.value = resultFootSteps?.items?.length ?? 0;
    globalStoreData.unreadTalesNum.value = resultTales?.items?.length ?? 0;

    doHttpGetMikaFootsteps(true);
    doHttpGetMikaTales(true);
    doHttpGetContribute();
  }

  /// 获取Mika成长足迹
  doHttpGetMikaFootsteps(bool isFirst) {
    Api.post((client) {
      return client.listMikaFootsteps(
          state.mikaFootstepPage.value, state.mikaFootstepPageSize.value);
    }).then((result) async {
      if (isFirst) {
        state.mikaFootstepTotalNumber.value = result?.totalNumber ?? 0;
        if (state.mikaFootstepTotalNumber.value > 6) {
          state.mikaFootstepTotalPage.value = (state.mikaFootstepTotalNumber.value / 6).ceil();
        } else {
          state.mikaFootstepTotalPage.value = 1;
        }
      }

      if (state.mikaFootstepPage.value == 1) {
        state.mikaFootstepList.value = result?.items ?? [];
      } else {
        if (result!.items!.isNotEmpty) {
          state.mikaFootstepList.value = result.items ?? [];
        }
      }
      state.mikaFootstepList.refresh();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 完成Mika成长足迹
  doHttpFinishFootstep(int index) {
    var codes = state.mikaFootstepList.value[index]?.finishCodes ?? [];
    if (!codes.contains(userCenter.user?.code)) {
      Api.post((client) {
        return client.finishFootstep(state.mikaFootstepList[index]!.id!);
      }).then((result) async {
        state.mikaFootstepList.value[index].finishCodes
            ?.add(userCenter.user!.code!);
        state.mikaFootstepList.refresh();
        _calculateUnRedStoryAndFootstep();
        showGrowFootprintDialog(state.mikaFootstepList.value[index],
            content: !codes.contains(userCenter.user?.code) ? "新的足迹" : "足迹");
      }).catchError((e) {
        if (e is RequestFailException) {
          MyToastUtil.showFormalToast(e.msg);
        } else {
          MyToastUtil.showFormalToast('网络请求出错辣~');
        }
      });
    } else {
      showGrowFootprintDialog(state.mikaFootstepList.value[index],
          content: "足迹");
    }
  }

  ///计算未读红点
  _calculateUnRedStoryAndFootstep() {
    // final footsteps = state.mikaFootstepList.value;
    // final unFinish = footsteps.firstWhereOrNull((element) {
    //   return !(element.finishCodes?.contains(userCenter.user?.code) ?? false);
    // });
    // globalStoreData.redPoint.hasNewFootStep.value = (unFinish != null);
    // final tales = state.mikaTalesList.value;
    // final unFinishTales = tales.firstWhereOrNull((element) {
    //   return !(element.finishCodes?.contains(userCenter.user?.code) ?? false);
    // });
    // globalStoreData.redPoint.hasNewStory.value = (unFinishTales != null);
  }

  /// 成长足迹上一页
  footstepPreviousPage() {
    state.mikaFootstepPage.value -= 1;
    doHttpGetMikaFootsteps(false);
  }

  /// 成长足迹下一页
  footstepNextPage() {
    state.mikaFootstepPage.value += 1;
    doHttpGetMikaFootsteps(false);
  }

  /// 获取Mika故事
  doHttpGetMikaTales(bool isFirst) {
    Api.post((client) {
      return client.ListMikaTales(
          state.mikaTalesPage.value, state.mikaTalesPageSize.value);
    }).then((result) async {
      if (isFirst) {
        state.mikaTalesTotalNumber.value = result?.totalNumber ?? 0;
        if (state.mikaTalesTotalNumber.value > 6) {
          state.mikaTalesTotalPage.value =
              (state.mikaTalesTotalNumber.value / 6).ceil();
        } else {
          state.mikaTalesTotalPage.value = 1;
        }
      }

      if (state.mikaTalesPage.value == 1) {
        state.mikaTalesList.value = result?.items ?? [];
      } else {
        if (result!.items!.isNotEmpty) {
          state.mikaTalesList.value = result.items ?? [];
        }
      }
      state.mikaFootstepList.refresh();
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 完成Mika故事
  doHttpFinishTale(int index) {
    var codes = state.mikaTalesList.value[index].finishCodes ?? [];
    if (!codes.contains(userCenter.user?.code)) {
      if (state.mikaTalesList.value[index]!.required!) {
        Api.post((client) {
          return client.finishTale(state.mikaTalesList.value[index]!.id!);
        }).then((result) async {
          state.mikaTalesList.value[index].finishCodes
              ?.add(userCenter.user!.code!);
          state.mikaTalesList.refresh();
          Get.toNamed(Routes.comic,
              parameters: {
                "isIdCar": "idCar"
              },
              arguments: state.mikaTalesList.value[index]);
          _calculateUnRedStoryAndFootstep();
          userCenter.calculateUnRedStoryAndFootstepNum("tales");
        }).catchError((e) {
          if (e is RequestFailException) {
            MyToastUtil.showFormalToast(e.msg);
          } else {
            MyToastUtil.showFormalToast('网络请求出错辣~');
          }
        });
      } else {
        Get.toNamed(Routes.comic,
                parameters: {
                  "taleId": "${state.mikaTalesList.value[index]!.id!}",
                  "isIdCar": "idCar"
                },
                arguments: state.mikaTalesList.value[index])
            ?.then((value) {
          state.mikaTalesList.value[index].finishCodes
              ?.add(userCenter.user!.code!);
          state.mikaTalesList.refresh();
        });
      }
    } else {
      Get.toNamed(Routes.comic, parameters: {
        "isIdCar": "idCar"
      },arguments: state.mikaTalesList.value[index]);
    }
  }

  /// 获取双方贡献值
  doHttpGetContribute() {
    Api.post((client) {
      return client.getContribute();
    }).then((result) async {
      final yokes = result?.items ?? [];
      double mYoke = 0.0;
      double oYoke = 0.0;
      double yokeSum = 0.0;
      if (yokes.isNotEmpty) {
        for (var yoke in yokes) {
          if (yoke.userCode == userCenter.user?.code) {
            mYoke = (((yoke.yoke)?.toDouble() ?? 0.0) / 10).clamp(0.0, 1.0);
          } else {
            oYoke = ((((yoke.yoke)?.toDouble()) ?? 0.0) / 10).clamp(0.0, 1.0);
          }
        }
      }

      yokeSum = mYoke + oYoke;
      if(mYoke > 0){
        state.myYoke.value = (mYoke / yokeSum).clamp(0.0, 1.0);
      }else{
        state.myYoke.value = 0.0;
      }

      if(oYoke > 0){
        state.otherYoke.value = (oYoke / yokeSum).clamp(0.0, 1.0);
      }else{
        state.otherYoke.value = 0.0;
      }

    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 故事上一页
  talePreviousPage() async {
    state.mikaTalesPage.value = 1;
    doHttpGetMikaTales(false);
  }

  /// 故事下一页
  taleNextPage() async {
    state.mikaTalesPage.value = state.mikaTalesPage.value += 1;
    doHttpGetMikaTales(false);
  }

  /// 获取mika图片
  String getMikaImg() {
    var img = "";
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
        default:
          img = 'assets/images/idcar_mika_4.png';
          break;
      }
    }
    return img;
  }

  /// 获取身高
  String getHeight() {
    var height = "";
    if (inBaby) {
      height = "20cm";
    } else {
      switch (userCenter.user?.mika?.level) {
        case 1:
          height = "20cm";
          break;
        case 2:
          height = "30cm";
          break;
        default:
          height = "35cm";
          break;
      }
    }
    return height;
  }

  /// 获取成长阶段
  String getStage() {
    var stage = "";
    if (inBaby) {
      stage = "婴儿期";
    } else {
      switch (userCenter.user?.mika?.level) {
        case 1:
          stage = "幼儿期";
          break;
        case 2:
          stage = "少年期";
          break;
        case 3:
          stage = "青年期";
          break;
      }
    }
    return stage;
  }

  /// 跳转身份羁绊值弹窗
  /// 因为一旦孵化就是幼儿期，而弹窗里都是下一级需要的信息，所以从婴儿期开始获取的下标从1（幼儿期）开始
  onShowIdCarDialog() {
    var item;
    if (inBaby) {
      item = state.levelUpBean.value!.items![0];
    } else {
      switch (userCenter.user?.mika?.level) {
        case 1:
          item = state.levelUpBean.value!.items![1];
          break;
        case 2:
          item = state.levelUpBean.value!.items![2];
          break;
        case 3:
          item = state.levelUpBean.value!.items![3];
          break;
      }
    }
    showIdCarDialog(userCenter.user!.mika?.yoke ?? 0, getStage(), item);
  }

  /// 计算Mika升级羁绊值
  double countYoke() {
    final userYoke = userCenter.user?.mika?.yoke?.toDouble() ?? 0.0;
    double divisor = 0.0;

    if (inBaby) {
      divisor = state.levelUpBean.value?.items?[0].yoke?.toDouble() ?? 0.0;
    } else {
      switch (userCenter.user?.mika?.level) {
        case 1:
          divisor = state.levelUpBean.value?.items?[1].yoke?.toDouble() ?? 0.0;
          break;
        case 2:
          divisor = state.levelUpBean.value?.items?[2].yoke?.toDouble() ?? 0.0;
          break;
        case 3:
          divisor = state.levelUpBean.value?.items?[3].yoke?.toDouble() ?? 0.0;
          break;
        default:
          divisor = 0.0;
      }
    }

    // 处理分母为0的情况
    if (divisor == 0) {
      return userYoke == 0 ? 1.0 : 0.0; // 根据业务逻辑调整
    }

    final ratio = userYoke / divisor;
    return ratio.clamp(0.0, 1.0); // 限制在0到1之间
  }

  /// 切换tab
  void onCheckTab(int index) {
    state.tabIndex.value = index;
  }

  /// 是否是新的成长足迹-Item用
  bool isNewFootstepToItem(int index) {
    var codes = state.mikaFootstepList.value[index].finishCodes ?? [];
    return !codes.contains(userCenter.user?.code);
  }

  /// 是否是新的故事-Item用
  bool isNewTalesToItem(int index) {
    var codes = state.mikaTalesList.value[index].finishCodes ?? [];
    return !codes.contains(userCenter.user?.code);
  }

  /// 更改滑动偏移量
  void updateScrollOffset(double offset) {
    final state = this.state;
    state.scrollOffset.value = offset.clamp(0, 100);
  }

}
