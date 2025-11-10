//list扩展方法
import 'dart:math';

extension ListExtension<T> on List<T> {
  /// 分组
  Map<K, List<T>> group<K>(K Function(T) keyFunc) {
    Map<K, List<T>> map = {};
    for (var item in this) {
      K key = keyFunc(item);
      map.putIfAbsent(key, () => []).add(item);
    }
    return map;
  }

  /// 分组
  Map<K, int> count<K>(K Function(T) keyFunc) {
    Map<K, int> map = {};
    for (var item in this) {
      K key = keyFunc(item);
      if (map.containsKey(key)) {
        map[key] = map[key]! + 1;
      } else {
        map[key] = 1;
      }
    }
    return map;
  }

  T random() {
    final index = Random().nextInt(length);
    return elementAt(index);
  }
}
