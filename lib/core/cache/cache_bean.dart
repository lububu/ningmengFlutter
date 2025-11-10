import 'package:json_annotation/json_annotation.dart';

part 'cache_bean.g.dart';


@JsonSerializable(genericArgumentFactories: true)
class CacheData extends Object {

  @JsonKey(name: 'data')
  String data;

  @JsonKey(name: 'cacheTime')
  int cacheTime;

  @JsonKey(name: 'validDuration')
  int validDuration;

  CacheData(this.data,this.cacheTime,this.validDuration,);

  factory CacheData.fromJson(
      Map<String, dynamic> json) => _$CacheDataFromJson(json);


  Map<String, dynamic> toJson() => _$CacheDataToJson(this);
}

extension CacheDataExt on CacheData {
  bool isValid() {
    return (DateTime.now().millisecondsSinceEpoch - cacheTime) < validDuration;
  }
}

