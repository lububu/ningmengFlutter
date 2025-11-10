import 'package:mika/view/drip/drip_upload_data.dart';

class DripDetailData {
  /// 相册创建时间
  DateTime createTime;

  /// 相册列表
  List<DripUploadData> photoList;

  DripDetailData(this.createTime, this.photoList);
}
