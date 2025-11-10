import 'package:json_annotation/json_annotation.dart'; 
  
part 'pay_order_data.g.dart';


@JsonSerializable()
  class PayOrderData extends Object {

  @JsonKey(name: 'orderId')
  String orderId;

  @JsonKey(name: 'isSub')
  bool? isSub;

  @JsonKey(name: 'onlySign')
  bool? onlySign;

  @JsonKey(name: 'url')
  String? url;

  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'result')
  Result? result;

  @JsonKey(name: 'body')
  String? body;

  PayOrderData(this.orderId,this.isSub,this.onlySign,this.url,this.type,this.result,this.body,);

  factory PayOrderData.fromJson(Map<String, dynamic> srcJson) => _$PayOrderDataFromJson(srcJson);

  Map<String, dynamic> toJson() => _$PayOrderDataToJson(this);

}

  
@JsonSerializable()
  class Result extends Object {

  @JsonKey(name: 'prepayid')
  String prepayid;

  @JsonKey(name: 'partnerid')
  String partnerid;

  @JsonKey(name: 'appid')
  String appid;

  @JsonKey(name: 'package')
  String package;

  @JsonKey(name: 'noncestr')
  String noncestr;

  @JsonKey(name: 'sign')
  String sign;

  @JsonKey(name: 'timestamp')
  String timestamp;

  Result(this.prepayid,this.partnerid,this.appid,this.package,this.noncestr,this.sign,this.timestamp,);

  factory Result.fromJson(Map<String, dynamic> srcJson) => _$ResultFromJson(srcJson);

  Map<String, dynamic> toJson() => _$ResultToJson(this);

}

  
