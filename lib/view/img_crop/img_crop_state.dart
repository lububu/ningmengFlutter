import 'package:crop/crop.dart';
import 'package:get/get.dart';

class ImgCropState {
  ImgCropState() {
    ///Initialize variables
  }

  /// 裁剪控制器
  final cropController = CropController();

  /// 图片本地路径
  var imgPath = ''.obs;

}
