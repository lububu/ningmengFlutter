import 'dart:collection';
import 'package:get/get.dart';

/// 缓存项封装类
class CacheItem<T> {
  final T value;
  final DateTime expireTime; // 过期时间

  CacheItem(this.value, Duration expiresIn)
      : expireTime = DateTime.now().add(expiresIn);

  bool get isExpired => DateTime.now().isAfter(expireTime);
}