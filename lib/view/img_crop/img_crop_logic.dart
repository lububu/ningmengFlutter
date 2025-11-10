import 'dart:io';
import 'dart:ui' as ui;
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

import 'img_crop_state.dart';

class ImgCropLogic extends GetxController {
  final ImgCropState state = ImgCropState();

  @override
  void onInit() {
    super.onInit();
    state.imgPath.value = Get.parameters["imgPath"] ?? "";
  }

  /// 裁剪
  Future<String> crop() async {
    final ui.Image? croppedUiImage = await state.cropController.crop();
    var byteData = await croppedUiImage?.toByteData(format: ui.ImageByteFormat.png);
    var buffer = byteData!.buffer.asUint8List();
    final Directory dir = await getApplicationDocumentsDirectory();
    final String path = '${dir.path}/image_${DateTime.now().millisecondsSinceEpoch}.jpg';
    await File(path).writeAsBytes(buffer);
    Get.back(result: {"cropImg": path});
    return path;
  }

}
