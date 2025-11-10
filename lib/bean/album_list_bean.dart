import 'package:json_annotation/json_annotation.dart';

part 'album_list_bean.g.dart';

@JsonSerializable()
class AlbumListBean {
  AlbumListBean({this.items});

  List<AlbumListItemBean>? items;

  factory AlbumListBean.fromJson(Map<String, dynamic> json) =>
      _$AlbumListBeanFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumListBeanToJson(this);
}

@JsonSerializable()
class AlbumListItemBean {
  AlbumListItemBean({
    this.id,
    this.name,
    this.cover,
    this.cover_type,
    this.count,
    this.create_time,
  });

  int? id;

  // 名称
  String? name;

  // 封面
  String? cover;

  // 封面图类型(1-最新照片,2-固定封面)
  int? cover_type;

  // 相册照片数量
  int? count;

  // 创建时间
  String? create_time;

  factory AlbumListItemBean.fromJson(Map<String, dynamic> json) =>
      _$AlbumListItemBeanFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumListItemBeanToJson(this);
}
