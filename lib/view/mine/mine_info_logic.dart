import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';

import '../../core/utils/app_utils.dart';
import '../../core/utils/date_util.dart';
import '../../core/utils/my_toast_util.dart';
import '../../dialog/public_dialog.dart';
import '../../message/message_manager.dart';
import '../../net/api.dart';
import '../../user/user_center.dart';
import 'mine_info_state.dart';

class MineInfoLogic extends GetxController {
  final MineInfoState state = MineInfoState();
  final userCenter = Get.find<UserManager>();

  @override
  void onInit() {
    super.onInit();
    state.infoType.value = int.parse(Get.parameters['infoType'] ?? '0');
    checkVersion();
    _initInfo();
  }

  /// 初始化信息
  _initInfo() {
    state.head.value = state.infoType.value == 0
        ? userCenter.user?.head ?? ''
        : userCenter.user?.other_user?.head ?? '';
    state.name.value = state.infoType.value == 0
        ? userCenter.user?.name ?? ''
        : userCenter.user?.other_user?.name ?? '';
    final sex = state.infoType.value == 0
        ? userCenter.user?.gender ?? ''
        : userCenter.user?.other_user?.gender ?? '';
    final birthday = state.infoType.value == 0
        ? userCenter.user?.birthday ?? ''
        : userCenter.user?.other_user?.birthday ?? '';
    final constellation = state.infoType.value == 0
        ? userCenter.user?.constellation ?? ''
        : userCenter.user?.other_user?.constellation ?? '';
    state.code.value = state.infoType.value == 0
        ? userCenter.user?.code ?? ''
        : userCenter.user?.other_user?.code ?? '';

    if(state.infoType.value == 0){
      state.loginTypeStr.value = userCenter.user?.loginTypeStr ?? '微信登录';
    }else{
      state.loginTypeStr.value = userCenter.user?.loginTypeToOtherStr ?? '微信登录';
    }

    state.versionCode.value = int.parse(AppUtils.getVersion());
    state.versionName.value = AppUtils.getVersionName();

    state.sex.value = sex.isEmpty ? '未知' : sex;
    state.birthday.value = birthday.isEmpty ? '未知' : birthday;
    state.constellation.value = constellation.isEmpty ? '未知' : constellation;
  }

  /// 设置星座
  void setConstellation() {
    state.constellation.value = DateUtil.setConstellation(state.birthday.value);
  }

  /// 修改信息
  void upInformation() {
    showPublicDizzyDialog(
      Get.context!,
      '此处信息修改后会同步到闺蜜证等处哦，确认修改吗？',
      '取消',
      '确认修改',
      () {},
      () {
        Api.post((client) {
          return client.modifyUserInfo(state.name.value, state.sex.value, '',
              state.birthday.value, state.constellation.value);
        }).then((v) {
          final um = Get.find<UserManager>();
          um.updateUserinfo().then((_){
            um.reportUserInfo();
          });
          MessageManager.syncStatusMessage(MessageManager.MESSAGE_USER_INFO_CHANGE);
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

  /// 检查并更新版本
  void checkVersion() {
    Api.post((client) {
      return client.versionUpdate();
    }).then((v) {
      if (v != null) {
        state.versionNewCode.value = v.version!;
        state.isforce.value = v.isForce == 1 ? true : false;
        state.upContent.value = v.description ?? "";
      }
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }
}
