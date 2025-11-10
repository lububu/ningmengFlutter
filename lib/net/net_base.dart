import 'package:json_annotation/json_annotation.dart';

part 'net_base.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class NetBase<T> {
  NetBase(this.code, this.msg, this.t, this.data, this.timestamp);

  factory NetBase.fromJson(
          Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$NetBaseFromJson(json, fromJsonT);

  int code;

  String? msg;

  String t; //"2022-10-28 22:23:09"

  T? data;

  int timestamp;

  Map<String, dynamic> toJson() => _$NetBaseToJson(this, (value) => T);
}
