import 'package:json_annotation/json_annotation.dart';

part 'album_save_bean.g.dart';

@JsonSerializable()
class AlbumSaveBean {
  AlbumSaveBean({
    this.status,
    this.keywords,
  });

  //	1-成功，2-有敏感词，3-图片违规
  int? status;

  //	敏感词
  List<String>? keywords;

  String getTipInfo() {
    if (status == 1) {
      return '保存成功噜~';
    } else if (status == 2) {
      var info = '';
      for (var item in keywords ?? []) {
        info += "“$item”" '、';
      }
      if (info.isNotEmpty) {
        info = info.substring(0, info.length - 1);
      }
      return '包含敏感内容，请修改一下吧';
    } else if (status == 3) {
      return '图片违规，请修改一下吧';
    }
    return '';
  }

  factory AlbumSaveBean.fromJson(Map<String, dynamic> json) =>
      _$AlbumSaveBeanFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumSaveBeanToJson(this);
}
