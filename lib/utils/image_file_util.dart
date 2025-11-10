import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';

/// 图片文件工具类
class ImageFileUtil {
  /// 从文件路径读取图片并转换为ui.Image对象
  ///
  /// [filePath] 图片文件路径
  /// 返回Future<ui.Image>对象
  static Future<ui.Image> loadImageFromFile(String filePath) async {
    final file = File(filePath);
    final bytes = await file.readAsBytes();
    return _bytesToImage(bytes);
  }

  /// 从文件对象读取图片并转换为ui.Image对象
  ///
  /// [file] 图片文件对象
  /// 返回Future<ui.Image>对象
  static Future<ui.Image> loadImageFromFileObject(File file) async {
    final bytes = await file.readAsBytes();
    return _bytesToImage(bytes);
  }

  /// 从Flutter asset路径读取图片并转换为ui.Image对象
  ///
  /// [assetPath] asset图片路径 (例如: 'assets/images/baby.png')
  /// 返回Future<ui.Image>对象
  static Future<ui.Image> loadImageFromAsset(String assetPath) async {
    final bytes = await rootBundle.load(assetPath);
    return _bytesToImage(bytes.buffer.asUint8List());
  }

  /// 从字节数据转换为ui.Image对象
  ///
  /// [bytes] 图片字节数据
  /// 返回Future<ui.Image>对象
  static Future<ui.Image> _bytesToImage(Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final frameInfo = await codec.getNextFrame();
    return frameInfo.image;
  }

  static Future<ui.Image> createTransparentImage(int width, int height) async {
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);
    // final paint = ui.Paint()
    //   ..color = const ui.Color(0x00000000) // 完全透明
    //   ..style = ui.PaintingStyle.fill;
    //
    // // 绘制一个透明的矩形
    // canvas.drawRect(
    //     ui.Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()), paint);

    final picture = recorder.endRecording();
    final image = await picture.toImage(width, height);
    return image;
  }

  /// 创建一个1x1像素的完全透明的ui.Image对象
  ///
  /// 返回Future<ui.Image>对象
  static Future<ui.Image> createOnePixelTransparentImage() async {
    return createTransparentImage(1, 1);
  }
}
