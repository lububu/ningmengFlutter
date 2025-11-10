// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pay_order_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PayOrderData _$PayOrderDataFromJson(Map<String, dynamic> json) => PayOrderData(
      json['orderId'] as String,
      json['isSub'] as bool?,
      json['onlySign'] as bool?,
      json['url'] as String?,
      json['type'] as String?,
      json['result'] == null
          ? null
          : Result.fromJson(json['result'] as Map<String, dynamic>),
      json['body'] as String?,
    );

Map<String, dynamic> _$PayOrderDataToJson(PayOrderData instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'isSub': instance.isSub,
      'onlySign': instance.onlySign,
      'url': instance.url,
      'type': instance.type,
      'result': instance.result,
      'body': instance.body,
    };

Result _$ResultFromJson(Map<String, dynamic> json) => Result(
      json['prepayid'] as String,
      json['partnerid'] as String,
      json['appid'] as String,
      json['package'] as String,
      json['noncestr'] as String,
      json['sign'] as String,
      json['timestamp'] as String,
    );

Map<String, dynamic> _$ResultToJson(Result instance) => <String, dynamic>{
      'prepayid': instance.prepayid,
      'partnerid': instance.partnerid,
      'appid': instance.appid,
      'package': instance.package,
      'noncestr': instance.noncestr,
      'sign': instance.sign,
      'timestamp': instance.timestamp,
    };
