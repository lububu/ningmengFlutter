import 'package:pigeon/pigeon.dart';

/// 广告信息模型
class AdModel {
  /// 广告位ID
  String? adId;

  /// 广告类型 1:开屏
  int? adType;

  Map<String, Object>? extra;

  AdModel({this.adId, this.adType, this.extra});
}

/// 广告错误信息模型
class AdErrorModel {
  /// 错误码
  int? errorCode;

  /// 错误信息
  String? errorMessage;

  /// 广告类型
  AdModel? adModel;

  AdErrorModel({this.errorCode, this.errorMessage, this.adModel});
}

/// 广告回调接口
@FlutterApi()
abstract class AdCallback {
  /// 广告加载成功
  void onLoadSuccess(AdModel adModel);

  /// 广告加载失败
  void onLoadError(AdErrorModel error);

  /// 广告展示成功
  void onShowSuccess(AdModel adModel);

  /// 广告展示失败
  void onShowError(AdErrorModel error);

  /// 广告被点击我叫mt
  void onClick(AdModel adModel);

  /// 广告跳过
  void onSkip(AdModel adModel);

  /// 广告关闭
  /// @param isReward 是否获取到奖励
  void onClose(bool isReward, AdModel adModel);

  /// 广告获取到奖励
  void onReward(AdModel adModel);
}

/// 广告服务接口
@HostApi()
abstract class AdInterface {
  /// 展示广告
  void showAd(AdModel adModel);


}
