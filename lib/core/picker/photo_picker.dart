import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mika/core/picker/photo_picker_data.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

import 'custom_asset_picker.dart';
import 'custom_assets_delegate.dart';

/// 从相册选择照片或者拍照的工具类
/// 使用前确认有对应权限
class PickerPhotoUtils {
  /// 从相册选择照片
  /// count 照片数量
  static Future<List<PhotoPickerData>> pickerPhoto({
    required BuildContext context,
    int count = 1,
  }) async {
    //vivo一个手机权限会弹2次，延迟一下，貌似能解决，
    await Future.delayed(const Duration(milliseconds: 500));
    List<PhotoPickerData> results = [];
    final pickerConfig = AssetPickerConfig(
      maxAssets: count,
      textDelegate: const AssetPickerTextDelegate(),
      requestType: RequestType.image,
      pathNameBuilder: (AssetPathEntity path) => switch (path) {
        final p when p.isAll => '全部',
        // 你也可以将类似的逻辑应用在其他常见的相册上。
        _ => path.name,
      },
    );
    final delegate = await findAssetDelegate(context, pickerConfig, count);
    if (delegate == null || !context.mounted) {
      return results;
    }
    final assets = await CustomAssetPicker.pickAssetsWithDelegate(context,
        delegate: delegate);
    if (assets != null) {
      for (var item in assets) {
        final file = await item.file;
        if (file?.path.isNotEmpty == true) {
          results.add(PhotoPickerData(file!.path, item.createDateTime));
        }
      }
    }
    return results;
  }

  /// 从相册选择照片并裁剪
  /// count 照片数量
  /// ratioX，ratioY 宽高比
  static Future<List<PhotoPickerData>> pickerPhotoAndCrop({
    required BuildContext context,
    int count = 1,
    double ratioX = 3,
    double ratioY = 4,
  }) async {
    List<PhotoPickerData> results = [];
    final pickerConfig = AssetPickerConfig(
      maxAssets: count,
      textDelegate: const AssetPickerTextDelegate(),
      requestType: RequestType.image,
      pathNameBuilder: (AssetPathEntity path) => switch (path) {
        final p when p.isAll => '全部',
        // 你也可以将类似的逻辑应用在其他常见的相册上。
        _ => path.name,
      },
    );
    //vivo一个手机权限会弹2次，延迟一下，貌似能解决，
    await Future.delayed(const Duration(milliseconds: 500));
    final delegate = await findAssetDelegate(context, pickerConfig, count);
    if (delegate == null || !context.mounted) {
      return results;
    }
    final assets = await CustomAssetPicker.pickAssetsWithDelegate(context,
        delegate: delegate);
    if (assets?.isNotEmpty == true) {
      for (var i = 0; i < assets!.length; i++) {
        final file = await assets[i].file;
        final newFile =
            await cropImage(path: file?.path, ratioX: ratioX, ratioY: ratioY);
        if (newFile?.isNotEmpty == true) {
          results.add(PhotoPickerData(newFile!, assets[i].createDateTime));
        }
      }
    }
    return results;
  }

  static final ImagePicker _picker = ImagePicker();

  /// 相机拍照
  /// save 是否保存到相册
  static Future<List<PhotoPickerData>> pickerCamera({save = false}) async {
    List<PhotoPickerData> results = [];
    final xFile = await _picker.pickImage(source: ImageSource.camera);
    if (save) {
      saveImageToPhotoAlbum(xFile?.path);
    }
    if (xFile != null) {
      results.add(PhotoPickerData(xFile.path, DateTime.now()));
    }
    return results;
  }

  /// 相机拍照并裁剪
  /// save 是否保存到相册
  /// ratioX，ratioY 宽高比
  static Future<List<PhotoPickerData>> pickerCameraAndCrop({
    required BuildContext context,
    bool save = false,
    double ratioX = 3,
    double ratioY = 4,
  }) async {
    List<PhotoPickerData> results = [];
    final xFile = await _picker.pickImage(source: ImageSource.camera);
    if (xFile != null) {
      final path =
          await cropImage(path: xFile.path, ratioX: ratioX, ratioY: ratioY);
      if (path?.isNotEmpty == true) {
        if (save) {
          saveImageToPhotoAlbum(path);
        }
        results.add(PhotoPickerData(path!, DateTime.now()));
      }
    }
    return results;
  }

  /// 保存图片到相册
  static void saveImageToPhotoAlbum(String? path) {
    if (path?.isNotEmpty == true) {
      PhotoManager.editor.saveImageWithPath(path!);
    }
  }

  /// 裁剪图片
  /// path 图片的路径
  /// ratioX，ratioY 宽高比
  static Future<String?> cropImage({
    required String? path,
    double ratioX = 3,
    double ratioY = 4,
  }) async {
    if (path?.isEmpty == true) {
      return null;
    }
    final result = await ImageCropper().cropImage(
      sourcePath: path!,
      aspectRatio: CropAspectRatio(ratioX: ratioX, ratioY: ratioY),
      uiSettings: [
        AndroidUiSettings(
            toolbarTitle: '',
            toolbarColor: Colors.black,
            toolbarWidgetColor: Colors.white,
            aspectRatioPresets: [
              CropAspectRatioPreset.original,
              CropAspectRatioPreset.square,
            ],
            hideBottomControls: true,
            cropGridColor: Colors.transparent),
        IOSUiSettings(
          title: '',
          doneButtonTitle: '确定',
          cancelButtonTitle: '取消',
          aspectRatioPresets: [
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.square,
          ],
        ),
      ],
    );
    return result?.path;
  }
}
