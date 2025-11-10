import 'package:json_annotation/json_annotation.dart';

part 'album_new_image.g.dart';

@JsonSerializable()
class AlbumNewImage extends Object {
  AlbumNewImage({
    this.image,
  });

  // 名称
  String? image;

  factory AlbumNewImage.fromJson(Map<String, dynamic> json) =>
      _$AlbumNewImageFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumNewImageToJson(this);
}
