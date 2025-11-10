// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhotoData _$PhotoDataFromJson(Map<String, dynamic> json) => PhotoData(
      url: json['url'] as String?,
      path: json['path'] as String?,
      imgData: _$JsonConverterFromJson<List<dynamic>, Uint8List>(
          json['imgData'], const Uint8ListConverter().fromJson),
    );

Map<String, dynamic> _$PhotoDataToJson(PhotoData instance) => <String, dynamic>{
      'url': instance.url,
      'path': instance.path,
      'imgData': _$JsonConverterToJson<List<dynamic>, Uint8List>(
          instance.imgData, const Uint8ListConverter().toJson),
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) =>
    json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);
