import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:mika/net/base/interceptor.dart';
import 'package:mika/net/net_base.dart';
import 'package:mika/net/normal_client.dart';

import '../core/cache/cache_manager.dart';
import '../dialog/public_dialog.dart';
import 'base/config.dart';
import 'base/request.dart' show Request;

class Api extends Request<NormalClient> {
  Api._privateConstructor() {
    _initCache();
  }

  final cacheManager = CustomCacheManager();

  _initCache() async {}

  static final Api _instance = Api._privateConstructor();

  static Api get instance => _instance;
  static const TEST_ENV = true;

  @override
  NormalClient createClient(Dio dio, {String? baseUrl}) {
    final client = NormalClient(dio, baseUrl: baseUrl ?? "");

    return client;
  }

  @override
  NetConfig getConfig() {
    const url = "https://mika.meizhuangji.cn";
    const test_url = "http://test-mika.yuan9.cn";
    return NetConfig(url, testUrl: test_url, publicEnv: !TEST_ENV);
  }

  @override
  Interceptor? getInterceptor() {
    return YLInterceptor();
  }

  static Future<R?> post<R>(Future<NetBase<R?>?>? Function(NormalClient cl) run,
      {bool isShowDialog = false,
      int closeDelayed = 100,
      bool test = false}) async {
    if (isShowDialog) {
      showPublicNetWorkProgressDialog();
    }
    R? data;
    try {
      var response = await run(_instance.client);

      if (response != null && response.code != 200) {
        throw RequestFailException(
            response.code, response.msg ?? "", response.t);
      } else {
        data = response?.data;
      }
    } finally {
      if (isShowDialog &&
          Get.isDialogOpen == true &&
          Get.rawRoute?.settings.name == 'PublicNetWorkProgressDialog') {
        await Future.delayed(Duration(milliseconds: closeDelayed));
        Get.back();
      }
    }
    return data;
  }

  static Future<NetBase<R?>?> postWithBase<R>(
      Future<NetBase<R?>?>? Function(NormalClient cl) run) async {
    var response = await run(_instance.client);
    return response;
  }
}

class RequestFailException extends Error {
  int code = 0;
  String msg = "";

  //请求时间
  String t = "";

  RequestFailException(this.code, this.msg, this.t);
}
