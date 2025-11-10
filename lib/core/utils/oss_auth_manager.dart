import 'package:flutter_oss_aliyun/flutter_oss_aliyun.dart';
import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';

import '../../bean/aliyun_oss_bean.dart';
import 'aliyun_oss_util.dart';

class OssAuthManager {
  static Auth? _currentAuth;
  static DateTime? _expirationTime;

  /// 获取当前有效的凭证
  static Auth? get accessToken => _currentAuth;

  /// 检查token是否过期
  static bool isTokenExpired() {
    return _expirationTime == null ||
        DateTime.now().isAfter(_expirationTime!);
  }

  /// 刷新token
  static Future<void> refreshToken({bool force = false}) async {
    if (!force && !isTokenExpired()) return;

    try {
      final dio = Dio();
      print("Requesting OSS token from: ${ALiYunOssUtil.stsUrl}");
      final response = await dio.get(ALiYunOssUtil.stsUrl);

      // 调试输出
      print("STS Response Type: ${response.data.runtimeType}");
      print("STS Response Data: ${response.data}");

      dynamic responseData = response.data;

      // 如果响应是字符串但看起来像JSON
      if (responseData is String &&
          responseData.trim().startsWith('{') &&
          responseData.trim().endsWith('}')) {
        try {
          responseData = jsonDecode(responseData);
          print("Decoded response to: ${responseData.runtimeType}");
        } catch (e) {
          print("JSON decode error: $e\nResponse: $responseData");
          rethrow;
        }
      }

      // 确保响应数据是Map类型
      if (responseData is! Map<String, dynamic>) {
        throw FormatException('Invalid STS response format: ${responseData.runtimeType}');
      }

      final token = ALiYunOssBean.fromJson(responseData);

      _currentAuth = Auth(
        accessKey: token.AccessKeyId!,
        accessSecret: token.AccessKeySecret!,
        expire: token.Expiration!,
        secureToken: token.SecurityToken!,
      );

      // 设置提前5分钟过期
      _expirationTime = DateTime.parse(token.Expiration!)
          .subtract(const Duration(minutes: 5));

      print("OSS Token Refreshed. Valid until $_expirationTime");
    } catch (e, stackTrace) {
      print("Failed to refresh OSS token: $e");
      print("Stack trace: $stackTrace");
      throw Exception('获取OSS凭证失败: $e');
    }
  }
}