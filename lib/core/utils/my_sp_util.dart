import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:mika/net/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 本地缓存工具类
class MySPUtil {
  // 单例生命。
  factory MySPUtil() => _instance;

  MySPUtil._internal();

  static final MySPUtil _instance = MySPUtil._internal();

  // 保持一个sp的引用
  static late final SharedPreferences _sp;

  /// 初始化方法，只调用一次
  static Future<MySPUtil> getInstance() async {
    SharedPreferences.setPrefix(Api.TEST_ENV ? "debug_cache" : "release_cache");
    _sp = await SharedPreferences.getInstance();
    return _instance;
  }

  /// 写入数据
  static void set<T>(String key, T value) {
    Type type = value.runtimeType;
    switch (type) {
      case String:
        _sp.setString(key, value as String);
        break;
      case int:
        _sp.setInt(key, value as int);
        break;
      case bool:
        _sp.setBool(key, value as bool);
        break;
      case double:
        _sp.setDouble(key, value as double);
        break;
    }
  }

  /// 存储JSON数据
  static void setJson(key, value) {
    value = jsonEncode(value);
    set(key, value);
  }

  /// 获取数据
  static T? get<T>(key) {
    var result = _sp.get(key);
    if (result != null) {
      return result as T;
    }
    return null;
  }

  ///获取JSON
  static Map<String, dynamic>? getJson(key) {
    String? result = _sp.getString(key);
    if (null != result && result.isNotEmpty) {
      return jsonDecode(result);
    }
    return null;
  }

  /// 获取所有的key
  static Set<String> getKeys() {
    return _sp.getKeys();
  }

  /// 判断数据中是否包含某个key
  static bool containsKey(String key) {
    return _sp.containsKey(key);
  }

  /// 删除数据中某个key
  static Future<bool> remove(String key) async {
    return await _sp.remove(key);
  }

  /// 清空所有数据
  static Future<bool> clear() async {
    return await _sp.clear();
  }

  /// 重新加载
  static Future<void> reload() async {
    return await _sp.reload();
  }
}
