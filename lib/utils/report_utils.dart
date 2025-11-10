import 'package:mika/bean/sign_contract_result.dart';
import 'package:mika/view/main/bean/store_data.dart';

import 'Analytics.dart';

///奖励的鱼干上报
reportAwardsFish(
  String source,
  List<Awards>? awards,
) {
  if (awards?.isNotEmpty != true) {
    return;
  }
  awards!.forEach((item) {
    reportAwardFish(source, item);
  });
}

///奖励的鱼干上报
reportAwardFish(
  String source,
  Awards? awards,
) {
  if (awards == null || awards!.type != "fish") {
    return;
  }
  ssReportSSEEvent("resource_change", parameters: {
    "change_reason": source,
    "change_name": "小鱼干",
    "change_type": "获取",
    "change_number": awards.count,
  });
}
///奖励的鱼干上报
reportUseFish(
    String source,
    Awards? awards,
    ) {
  if (awards == null || awards!.type != "fish") {
    return;
  }
  ssReportSSEEvent("resource_change", parameters: {
    "change_reason": source,
    "change_name": "小鱼干",
    "change_type": "消耗",
    "change_number": awards.count,
  });
}
///奖励的家具上报
reportAwardFurniture(
  String source,
  List<Awards>? awards,
) {
  if (awards?.isNotEmpty != true) {
    return;
  }
  final list = [];
  for (var item in awards!) {
    if (item.type != "furniture") {
      continue;
    }
    final reportJson = item.furniture?.getReportJson();
    if (reportJson != null) {
      list.add(reportJson);
    }
  }
  if (list.isNotEmpty) {
    ssReportSSEEvent("furniture_get", parameters: {
      "entrance": source,
      "furniture_list": list,
    });
  }
}
