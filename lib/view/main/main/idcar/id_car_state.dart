import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';

import '../../../../bean/level_up_bean.dart';
import '../../../../bean/mika_footstep_bean.dart';
import '../../../../bean/mika_tales_bean.dart';

class IdCarState {
  IdCarState() {
    ///Initialize variables
  }

  var statusBarHeight = 0.0.obs;

  /// 滑动偏移量
  var scrollOffset = 0.0.obs;

  /// tab下标
  var tabIndex = 0.obs;

  /// 配置实体类
  var levelUpBean = Rx<LevelUpBean?>(null);

  /// 成长足迹列表
  var mikaFootstepList = <MikaFootstepItems>[].obs;
  /// 成长足迹总条数
  var mikaFootstepTotalNumber = 0.obs;
  /// 成长足迹总页数
  var mikaFootstepTotalPage = 0.obs;
  /// 成长足迹当前页码
  var mikaFootstepPage = 1.obs;
  /// 成长足迹每页条数
  var mikaFootstepPageSize = 6.obs;

  /// 故事列表
  var mikaTalesList = <MikaTalesItems>[].obs;
  /// 故事总条数
  var mikaTalesTotalNumber = 0.obs;
  /// 故事总页数
  var mikaTalesTotalPage = 0.obs;
  /// 故事当前页码
  var mikaTalesPage = 1.obs;
  /// 故事每页条数
  var mikaTalesPageSize = 6.obs;

  /// 我的贡献值
  var myYoke = 0.0.obs;
  /// 对方的贡献值
  var otherYoke = 0.0.obs;

  /// mika升级进度
  var yokeProgress = 0.0.obs;
}
