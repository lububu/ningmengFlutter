import 'package:get/get.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/user/user_center.dart';

import '../bean/baby_task_bean.dart';

///完成某一个任务
//diary :记录心情日记   decoration:放置一个家具  question:完成一次Mika问答   compelte_task:完成今日任务 chat:找ta哔哔一下 anniversary:添加纪念日
//ad:看广告，注意看广告这个每个地方是单独的，比如从孵化任务去看广告次数的不会计入每日任务，所以请在ad后加后缀来区分
finishTask(String type) {
  print("任务完成:$type");
  final um = Get.find<UserManager>();
  final cacheKey =
      "task_finish${um.user?.code ?? ""}_${um.user?.mika?.mika_no ?? ""}";
  final taskCache = MySPUtil.getJson(cacheKey);
  DayFinishCache? dayFinishCache;

  ///格式化当前日期
  final day = DateTime.now();
  final formatDay = "${day.year}-${day.month}-${day.day}";
  if (taskCache != null) {
    final cache = DayFinishCache.fromJson(taskCache);
    if (cache.date == formatDay) {
      dayFinishCache = cache;
    }
  }
  dayFinishCache ??= DayFinishCache(
    formatDay,
    {},
  );
  final count = dayFinishCache.finishMap?[type] ?? 0;
  dayFinishCache.finishMap?[type] = count + 1;
  MySPUtil.setJson(cacheKey, dayFinishCache.toJson());

  ///重新刷新下用户中心的任务完成缓存
  Get.find<UserManager>().loadTask();
}
