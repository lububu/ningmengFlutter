import 'package:json_annotation/json_annotation.dart';

part 'album_detail_bean.g.dart';

@JsonSerializable()
class AlbumDetailBean {
  AlbumDetailBean({
    this.id,
    this.name,
    this.cover,
    this.create_time,
    this.pictures,
  });

  int? id;

  int? aaaaa;

  // 名称
  String? name;

  // 封面
  String? cover;

  // 创建时间
  String? create_time;

  // 相册内容列表
  List<AlbumDetailItemBean>? pictures;

  factory AlbumDetailBean.fromJson(Map<String, dynamic> json) =>
      _$AlbumDetailBeanFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumDetailBeanToJson(this);
}

@JsonSerializable()
class AlbumDetailItemBean {
  AlbumDetailItemBean({
    this.id,
    this.note,
    this.image,
    this.create_time,
  });

  int? id;

  // 随笔
  String? note;

  // 图片
  String? image;

  // 创建时间
  String? create_time;

  factory AlbumDetailItemBean.fromJson(Map<String, dynamic> json) =>
      _$AlbumDetailItemBeanFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumDetailItemBeanToJson(this);
}

@JsonSerializable()
class AlbumUploadItemBean {
  AlbumUploadItemBean({
    this.note,
    this.image,
    this.time,
  });

  // 随笔
  String? note;

  // 图片
  String? image;

  // 创建时间
  String? time;

  factory AlbumUploadItemBean.fromJson(Map<String, dynamic> json) =>
      _$AlbumUploadItemBeanFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumUploadItemBeanToJson(this);
}

@JsonSerializable()
class AlbumPictureBean {
  AlbumPictureBean(this.time, this.photoList);

  // 创建时间
  String time;

  // 相册内容列表
  List<AlbumDetailItemBean> photoList;

  factory AlbumPictureBean.fromJson(Map<String, dynamic> json) =>
      _$AlbumPictureBeanFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumPictureBeanToJson(this);
}
