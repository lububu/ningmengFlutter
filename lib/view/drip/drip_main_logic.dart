import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/net/api.dart';
import 'package:mika/user/user_center.dart';
import '../../app.dart';
import '../../bean/album_list_bean.dart';
import '../../dialog/drip_edit_dialog.dart';
import '../../dialog/drip_single_edit_dialog.dart';
import '../../event/drip_event.dart';
import '../../main.dart';
import '../../message/message_manager.dart';
import '../../route/Routes.dart';
import 'drip_main_state.dart';

class DripMainLogic extends GetxController {
  final DripMainState state = DripMainState();
  final userCenter = Get.find<UserManager>();

  final PageController pageController = PageController(viewportFraction: 0.82);

  //缩放系数
  final double scaleFactor = 0.8;

  late StreamSubscription<DripEvent> _event;

  @override
  void onInit() {
    super.onInit();
    state.statusBarHeight.value = MediaQuery.of(Get.context!).padding.top;
    state.bottomNaviHeight.value = MediaQuery.of(Get.context!).padding.bottom;
    state.pageHeight.value = 294.w * 1.44 + 20.h;
    pageController.addListener(() {
      state.currPageValue.value = pageController.page!;
    });
    _requestAlbumList();
    _event = App.eventBus.on<DripEvent>().listen((event) {
      if (event.message == 'change_success' ||
          event.message == 'create_success' ||
          event.message == 'delete_success') {
        _requestAlbumList();
      }
    });
  }

  @override
  void onClose() {
    super.onClose();
    pageController.dispose();
    _event.cancel();
  }

  void _requestAlbumList() {
    Api.post((client) {
      return client.requestAlbumList();
    }).then((v) {
      state.albumList.value = v?.items ?? [];
      if (state.albumList.length == 1 && state.currPageValue.value != 0) {
        pageController.jumpTo(0);
      }
      var count = 0;
      for (var item in state.albumList) {
        count += item.count ?? 0;
      }
      state.totalCount.value = count;
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
      onBackClick();
    });
  }

  void onBackClick() {
    Get.back();
  }

  void onCreateClick() {
    Get.toNamed(Routes.dripCreate,
        arguments: {'albumCount': state.albumList.length});
  }

  void onEditClick(int index) {
    if (state.albumList.length == 1) {
      _showSingleDialog(index);
    } else {
      _showNormalDialog(index);
    }
  }

  void _showSingleDialog(int index) {
    final data = state.albumList[index];
    Get.bottomSheet(
      enableDrag: false,
      PopScope(
        canPop: true,
        child: DripSingleEditDialog(
          onResult: (result) {
            Get.back();
            if (result == 0) {
              //编辑
              Get.toNamed(Routes.dripCreate, arguments: {
                'data': data,
                'albumCount': state.albumList.length
              });
            }
          },
        ),
      ),
    );
  }

  void _showNormalDialog(int index) {
    final data = state.albumList[index];
    Get.bottomSheet(
      enableDrag: false,
      PopScope(
        canPop: true,
        child: DripEditDialog(
          isShowTop: index != 0,
          onResult: (result) {
            if (result == 0) {
              //置顶
              Get.back();
              _onTopClick(data);
            } else if (result == 1) {
              //编辑
              Get.back();
              Get.toNamed(Routes.dripCreate, arguments: {
                'data': data,
                'albumCount': state.albumList.length
              });
            } else if (result == 2) {
              //删除
              _onDeleteClick(data);
            }
          },
        ),
      ),
    );
  }

  void _onTopClick(AlbumListItemBean data) {
    if (state.albumList.indexOf(data) <= 0) {
      return;
    }
    if (data.id == null) {
      return;
    }
    Api.post((client) {
      return client.requestTopAlbum(data.id!);
    }).then((v) {
      _requestAlbumList();
      MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_ALBUM);
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  void _onDeleteClick(AlbumListItemBean data) {
    if (data.id == null || Get.context == null) {
      return;
    }
    showPublicDizzyDialog(
      Get.context!,
      '删除相册，会将照片一起删除呦，确认删除吗？',
      '取消',
      '确认删除',
      () {},
      () {
        Get.back();
        Api.post((client) {
          return client.requestDeleteAlbum(data.id!);
        }).then((v) {
          MyToastUtil.showFormalToast('删除成功辣~');
          _requestAlbumList();
          MessageManager.syncStatusMessage(MessageManager.MESSAGE_FRESH_ALBUM);
        }).catchError((e) {
          if (e is RequestFailException) {
            MyToastUtil.showFormalToast(e.msg);
          } else {
            MyToastUtil.showFormalToast('网络请求出错辣~');
          }
        });
      },
    );
  }

  void onDetailClick(AlbumListItemBean data) {
    Get.toNamed(Routes.dripDetail, arguments: {
      'data': data,
      'albumCount': state.albumList.length,
      'photoCount': state.totalCount.value - (data.count ?? 0)
    });
  }
}
