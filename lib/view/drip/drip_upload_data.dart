class DripUploadData {
  /// 照片id
  int id;

  /// 照片路径
  String path;

  /// 照片拍摄时间
  DateTime createTime;

  /// 照片上传时间
  DateTime uploadTime;

  /// 随笔
  String note;

  DripUploadData(
    this.id,
    this.path,
    this.note,
    this.createTime,
    this.uploadTime,
  );
}
