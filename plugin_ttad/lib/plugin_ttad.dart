
import 'plugin_ttad_platform_interface.dart';

class TTADInfo {

  // 返回类型
  // 跳过
  static const String RESULT_TYPE_SKIP = 'result_type_skip';
  // 奖励验证通过
  static const String RESULT_TYPE_REWARD_THROUGH = 'result_type_reward_through';
  // 奖励验证未通过
  static const String RESULT_TYPE_REWARD_FAIL = 'result_type_reward_fail';
  // 广告加载失败
  static const String RESULT_TYPE_LOAD_FAIL = 'result_type_load_fail';
  static const String resultType = 'resultType';

  // 奖励名称
  static const String rewardName = 'rewardName';

  // 奖励数量
  static const String rewardAmount = 'rewardAmount';

  // 建议发放的奖励比例
  static const String rewardPropose = 'rewardPropose';

  Future<Map> getTTADInfo(Map map) {
    return PluginTtadPlatform.instance.getTTADInfo(map);
  }
}
