import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'config.dart';
import 'dio_engine.dart';

/// client事例
/// @RestApi(baseUrl: 'https://yuan9.cn')
/// abstract class RestClient {
///   factory RestClient(Dio dio, {String? baseUrl}) = _RestClient;
///
///   @GET('/tasks')
///   Future<List<Task>> getTasks();
/// }
///
/// @JsonSerializable()
/// class Task {
///   const Task({this.id, this.name, this.avatar, this.createdAt});
///
///   factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);
///
///   final String? id;
///   final String? name;
///   final String? avatar;
///   final String? createdAt;
///
///   Map<String, dynamic> toJson() => _$TaskToJson(this);
/// }
///
/// 官方文档：https://github.com/trevorwang/retrofit.dart
abstract class Request<CLIENT> {
  Request() {
    final config = getConfig();
    final baseUrl = (!config.publicEnv && config.testUrl != null) ? config.testUrl : config.baseUrl;
    _client = createClient(IoEngine().dio(config: getConfig(), interceptor: getInterceptor()), baseUrl: baseUrl);
  }

  late CLIENT _client;

  NetConfig getConfig();

  /// 如果加密方式/公共参数方式和康康设计上是一样的，可以继承YLInterceptor来配置
  Interceptor? getInterceptor();

  CLIENT createClient(Dio dio, {String? baseUrl});

  CLIENT get client => _client;
}