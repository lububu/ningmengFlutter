// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'net_base.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NetBase<T> _$NetBaseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    NetBase<T>(
      (json['code'] as num).toInt(),
      json['msg'] as String?,
      json['t'] as String,
      _$nullableGenericFromJson(json['data'], fromJsonT),
      (json['timestamp'] as num).toInt(),
    );

Map<String, dynamic> _$NetBaseToJson<T>(
  NetBase<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'code': instance.code,
      'msg': instance.msg,
      't': instance.t,
      'data': _$nullableGenericToJson(instance.data, toJsonT),
      'timestamp': instance.timestamp,
    };

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) =>
    input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) =>
    input == null ? null : toJson(input);
