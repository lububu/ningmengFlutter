import 'dart:convert';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import 'cache_bean.dart';

class CustomCacheManager extends CacheManager {
  static const key = 'jsonCacheDao';

  ///单例模式
  static CustomCacheManager? _instance;

  factory CustomCacheManager() => _getInstance();

  static CustomCacheManager _getInstance() {
    _instance ??= CustomCacheManager._internal();
    return _instance!;
  }

  CustomCacheManager._internal()
      : super(Config(
          key,
          maxNrOfCacheObjects: 100, // 最大缓存数
          stalePeriod: const Duration(days: 7), // 默认过期时间
        ));
}

Future<T?> getCacheData<T>(String key, T? Function(Object?) fromJsonT,
    {bool ignoreTime = false}) async {
  final file = await CustomCacheManager().getFileFromCache(key);
  if (file != null) {
    final str = utf8.decode(await file.file.readAsBytes());
    if (str.isEmpty) {
      return null;
    }
    CacheData bean = CacheData.fromJson(json.decode(str));
    if (ignoreTime || bean.isValid()) {
      return fromJsonT(json.decode(bean.data));
    } else {
      await CustomCacheManager().removeFile(key);
    }
  }
  return null;
}

saveCacheData(String key, String? data, Duration duration) {
  print("缓存数据:${key}  ${data}");
  if (data?.isEmpty ?? true) {
    CustomCacheManager().removeFile(key);
    return;
  }
  final cacheData = CacheData(
      data!, DateTime.now().millisecondsSinceEpoch, duration.inMilliseconds);
  final str = json.encode(cacheData);
  CustomCacheManager().putFile(key, utf8.encode(str)).then((v) {
    print("缓存完毕");
  }).catchError((e) {
    print("缓存出错:${e.toString()}");
  });
}
