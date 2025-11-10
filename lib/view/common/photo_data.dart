
import 'dart:typed_data';

import 'package:json_annotation/json_annotation.dart' show JsonConverter, JsonSerializable;
part 'photo_data.g.dart';

// 传送到照片浏览页的数据
@JsonSerializable()
class PhotoData{
  String? url;
  String? path;
  @Uint8ListConverter()
  Uint8List? imgData;
  PhotoData({this.url,this.path,this.imgData});


  factory PhotoData.fromJson(Map<String, dynamic> json) =>
      _$PhotoDataFromJson(json);

  Map<String, dynamic> toJson() => _$PhotoDataToJson(this);
}


class Uint8ListConverter extends JsonConverter<Uint8List, List<dynamic>> {
  const Uint8ListConverter();

  @override
  Uint8List fromJson(List<dynamic> json) {
    return Uint8List.fromList(json.cast<int>());
  }

  @override
  List<int> toJson(Uint8List object) {
    return object.toList();
  }
}
