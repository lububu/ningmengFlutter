import 'package:json_annotation/json_annotation.dart'; 
  
part 'order_status_data.g.dart';


@JsonSerializable()
  class OrderStatusData extends Object {

  @JsonKey(name: 'status')
  int status;

  OrderStatusData(this.status,);

  factory OrderStatusData.fromJson(Map<String, dynamic> srcJson) => _$OrderStatusDataFromJson(srcJson);

  Map<String, dynamic> toJson() => _$OrderStatusDataToJson(this);

}

  
