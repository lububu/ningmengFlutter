import 'package:json_annotation/json_annotation.dart';
part 'mine_feedback_data.g.dart';

@JsonSerializable(explicitToJson: true)
class MineFeedBackData {
  List<MineFeedBackItemsData>? items;

  MineFeedBackData({
    required this.items,
  });

  factory MineFeedBackData.fromJson(Map<String, dynamic> json) =>
      _$MineFeedBackDataFromJson(json);
  Map<String, dynamic> toJson() => _$MineFeedBackDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MineFeedBackItemsData {
  int? id;
  int? user_id;
  String? text;
  int? type;
  String? channel;
  String? model;
  String? create_time;

  MineFeedBackItemsData({
    required this.id,
    required this.user_id,
    required this.text,
    required this.type,
    required this.channel,
    required this.model,
    required this.create_time,
  });

  factory MineFeedBackItemsData.fromJson(Map<String, dynamic> json) =>
      _$MineFeedBackItemsDataFromJson(json);
  Map<String, dynamic> toJson() => _$MineFeedBackItemsDataToJson(this);
}
