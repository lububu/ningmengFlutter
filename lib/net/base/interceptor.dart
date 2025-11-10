import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' as getx;
import 'package:mika/core/utils/app_utils.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:thinking_analytics/td_analytics.dart';

import '../../constant/login.dart';
import '../api.dart';
import 'security.dart';

class YLInterceptor extends Interceptor {
  final userCenter = getx.Get.find<UserManager>();

  String aesKey() {
    return LoginConstant.AES_KEY;
  }

  String hexKey() {
    return '';
  }

  /// 公共参数事例，根据自己项目按这种方式构建map

  Future<Map<String, dynamic>> getPublicParameters() async {
    final hashMap = <String, dynamic>{};
    if (Platform.isAndroid) {
      hashMap['clientType'] = 'Android';
      hashMap['channel'] = AppUtils.getChannel();

      hashMap['androidId'] = AppUtils.getAndroidId();
      hashMap['deviceId'] = AppUtils.getAndroidId();
      hashMap['device'] = AppUtils.getAndroidId();
    } else if (Platform.isIOS) {
      hashMap['channel'] = 'AppStore';
      hashMap['clientType'] = 'ios';
      hashMap['channel'] = AppUtils.getChannel();
      hashMap['deviceId'] = AppUtils.getDeviceId();
      hashMap['device'] = AppUtils.getDeviceId();

      hashMap['idfv'] = AppUtils.getIdfv();
      hashMap['idfa'] = AppUtils.getIdfa();
      // hashMap['caid'] = AppUtils.g();
    }
    hashMap['model'] = AppUtils.getPhoneModel();
    hashMap["zoneOffsetMinutes"] = DateTime.now().timeZoneOffset.inMinutes;
    hashMap['version'] = AppUtils.getVersion();
    hashMap['appid'] = AppUtils.getAppId();
    hashMap['taDistinctId'] = taDistinctId;

    hashMap['timestamp'] = DateTime.now().millisecondsSinceEpoch;
    final user = userCenter.user;
    if (user != null) {
      hashMap['code'] = user.code;
      // hashMap['code'] = "2595906";
      if (user.mika?.mika_no?.isNotEmpty == true) {
        hashMap['mikaNo'] = user.mika?.mika_no;
      }
      if (user.other_user?.code?.isNotEmpty == true) {
        hashMap['otherCode'] = user.other_user?.code;
      }
      hashMap['level'] = user.mika?.level ?? 0;
    }
    // hashMap['taDeviceId'] = NetConfig.distinctId;
    log("请求公共参数:${hashMap.toString()}");
    return hashMap;
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final hashMap = await getPublicParameters();
      final headersJson = _encodeHeadersJson(hashMap);
      final newHeader = {'cp': _getValueEncoded(headersJson)};
      options.headers = newHeader;

      options.data = await _postNewFields(options.data);
      if (Api.TEST_ENV) {
        print(
          'YLInterceptor：${options.path} CP ：${_getValueEncoded(headersJson)}',
        );
      }
    } catch (e) {
      if (Api.TEST_ENV) print('YLInterceptor onRequest 发生错误: $e');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    try {
      final data = response.data;
      if (data is Map) {
        _handleResponseCode(data);
        if (Api.TEST_ENV || kDebugMode) {
          log(
            'YLInterceptor uri：${response.realUri}  onResponse ：${json.encode(data)}',
          );
        }
      }
    } catch (e) {
      if (Api.TEST_ENV) print('YLInterceptor onResponse 发生错误: $e');
    }
    super.onResponse(response, handler);
  }

  /// 编码请求头的 JSON 字符串
  String _encodeHeadersJson(Map<String, dynamic> hashMap) {
    return (Api.TEST_ENV)
        ? jsonEncode(hashMap)
        : AesUtil.encode(jsonEncode(hashMap), aesKey());
  }

  /// 处理响应状态码
  void _handleResponseCode(Map data) {
    final realData = data["data"];

    ///解密
    if (!Api.TEST_ENV && realData is String && realData.isNotEmpty) {
      final string =
          AesUtil.decode(realData!, encryptKey: LoginConstant.AES_KEY);
      try {
        Map<String, dynamic> jsonMap = jsonDecode(string);
        data["data"] = jsonMap;
      } catch (e) {
        print(e);
        data["data"] = string;
      }
    }
  }

  String _getValueEncoded(String? value) {
    if (value == null || value.isEmpty) {
      return '';
    }

    final newValue = value.replaceAll('\n', '');
    for (int i = 0; i < newValue.length; i++) {
      final int codeUnit = newValue.codeUnitAt(i);
      if (codeUnit <= 0x1f || codeUnit >= 0x7f) {
        return Uri.encodeComponent(newValue);
      }
    }
    return newValue;
  }

  Future<dynamic> _postNewFields(dynamic body) async {
    if (body is FormData) {
      return _processFormData(body);
    } else if (body is Map) {
      return _processMapBody(body);
    }
    return body;
  }

  Future<FormData> _processFormData(FormData body) async {
    final newBody = <String, dynamic>{};
    for (final entry in body.fields) {
      final key = entry.key;
      final value = entry.value;
      if (key.endsWith('[]')) {
        final newKey = key.substring(0, key.length - 2);
        newBody[newKey] = value.isEmpty
            ? ''
            : (jsonDecode(value) as List<dynamic>)
                .map((e) => e.toString())
                .toList();
      } else if (key.endsWith('{}')) {
        final newKey = key.substring(0, key.length - 2);
        newBody[newKey] = value.isEmpty
            ? ''
            : Map<String, String>.from(
                jsonDecode(value) as Map<String, dynamic>,
              );
      } else {
        newBody[key] = value;
      }
    }

    final formDataValue = _encodeHeadersJson(newBody);
    if (Api.TEST_ENV) {
      print('YLInterceptor：post Data ：$formDataValue');
    }
    return FormData.fromMap({'data': formDataValue});
  }

  Future<FormData> _processMapBody(Map body) async {
    final newBody = <String, dynamic>{};
    body.forEach((key, value) {
      if (key.endsWith('[]')) {
        final newKey = key.substring(0, key.length - 2);
        newBody[newKey] = value.isEmpty
            ? ''
            : (jsonDecode(value) as List<dynamic>)
                .map((e) => e.toString())
                .toList();
      } else if (key.endsWith('{}')) {
        final newKey = key.substring(0, key.length - 2);
        newBody[newKey] = value.isEmpty
            ? ''
            : Map<String, String>.from(
                jsonDecode(value) as Map<String, dynamic>,
              );
      } else {
        newBody[key] = value;
      }
    });

    final formDataValue = _encodeHeadersJson(newBody);
    if (Api.TEST_ENV) {
      print('YLInterceptor：post Data ：$formDataValue');
    }
    return FormData.fromMap({'data': formDataValue});
  }
}
