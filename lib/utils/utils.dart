import 'package:get/get.dart';
import 'package:mika/main.dart';
import 'package:mika/user/user_center.dart';

assetPath(String name) {
  return "assets/images/$name";
}

class FontFamily {
  static const String jcytFont = "jcytFont";
  static const String jnbbhFont = "jnbbhFont";
}

///稳定排序，解决dart语言中数据集大小大于32时是非稳定排序导致的问题
void stableSort<E>(List<E> list, int Function(E, E) compare) {
  if (list.length <= 1) return;

  final mid = list.length ~/ 2;
  final left = list.sublist(0, mid);
  final right = list.sublist(mid);

  // 递归分治
  stableSort(left, compare);
  stableSort(right, compare);

  // 合并有序子数组
  int i = 0, j = 0, k = 0;
  while (i < left.length && j < right.length) {
    if (compare(left[i], right[j]) <= 0) {
      list[k++] = left[i++];
    } else {
      list[k++] = right[j++];
    }
  }
  while (i < left.length) list[k++] = left[i++];
  while (j < right.length) list[k++] = right[j++];
}

String replaceName(String text) {
  final map = globalStoreData.formatMap;
  if (map.isEmpty) {
    return text;
  }
  for (var item in map.entries) {
    text = text.replaceAll(item.key, item.value);
  }
  return text;
}
