import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_oss_aliyun/flutter_oss_aliyun.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

import '../../bean/aliyun_oss_bean.dart';
import 'oss_auth_manager.dart';

class ALiYunOssUtil {
  static const String endpoint = 'oss-cn-hangzhou.aliyuncs.com';
  static const String stsUrl = 'https://test-fast.yuan9.cn/api/common/osstoken';
  static const String bucketName = 'lmfasting';
  static const String imgUrl = "http://d.lmfasting.cn";

  factory ALiYunOssUtil() => _instance;

  ALiYunOssUtil._internal();

  static final ALiYunOssUtil _instance = ALiYunOssUtil._internal();

  /// 初始化方法，只调用一次
  static Future<ALiYunOssUtil> getInstance() async {
    _ossInit();
    return _instance;
  }

  /// 使用OssAuthManager中的token初始化OSS客户端
  static Future<void> _ossInit() async {
    // 确保使用最新token初始化
    await OssAuthManager.refreshToken();
    _updateClientWithCurrentToken();
  }

  /// 使用当前token更新OSS客户端配置
  static void _updateClientWithCurrentToken() {
    Client.init(
      stsUrl: stsUrl,
      ossEndpoint: endpoint,
      bucketName: bucketName,
      authGetter: () => OssAuthManager.accessToken!,
    );
  }

  /// 确保有有效的token
  static Future<void> ensureValidToken() async {
    if (OssAuthManager.isTokenExpired()) {
      await OssAuthManager.refreshToken();
      _updateClientWithCurrentToken();
    }
  }

  /// 上传单个图片 (增强安全性和错误处理)
  static Future<String> uploadImage({
    required String filePath,
    Function(int progress)? progressCallback,
    int maxRetry = 2, // 最多重试2次
  }) async {
    int retryCount = 0;

    while (retryCount <= maxRetry) {
      try {
        // 确保有有效的token
        await ensureValidToken();

        final file = await compressImage(File(filePath));
        if (file == null) {
          return '';
        }

        final fileBytes = await file.readAsBytes();
        final filename = "mika/album/${md5.convert(utf8.encode(basename(file.path)))}.jpg";

        final assetList = [
          AssetEntity(
            filename: filename,
            bytes: fileBytes,
            option: PutRequestOption(
              onSendProgress: (count, total) {
                progressCallback?.call((count * 100) ~/ total);
              },
              override: true,
            ),
          )
        ];

        List<Response<dynamic>> list = await Client().putObjects(assetList);

        if (list.isNotEmpty) {
          return "$imgUrl${list[0].realUri.path}";
        }
        return '';
      } on DioException catch (e) {
        retryCount++;

        if (e.response?.statusCode == 403 && retryCount <= maxRetry) {
          // 强制刷新凭证并重试
          await OssAuthManager.refreshToken();
          _updateClientWithCurrentToken();
        } else {
          // 非403错误或重试次数用完
          throw Exception('上传失败: ${e.message} [${e.response?.statusCode}]');
        }
      } catch (e) {
        retryCount++;
        if (retryCount > maxRetry) {
          throw Exception('上传失败: $e');
        }
      }
    }

    return '';
  }

  /// 上传多个图片
  static Future<List<String>> uploadImages({
    required List<String> fileList,
    Function(int progress)? progressCallback,
  }) async {
    // 确保有有效的token
    await ensureValidToken();

    List<AssetEntity> assetList = [];
    for (var item in fileList) {
      final file = await compressImage(File(item));
      if (file == null) {
        continue;
      }
      final fileBytes = await file.readAsBytes();

      final filename = "mika/album/${md5.convert(utf8.encode(basename(file.path)))}.jpg";
      assetList.add(AssetEntity(
        filename: filename,
        bytes: fileBytes,
        option: PutRequestOption(
          onSendProgress: (count, total) {},
          override: true,
        ),
      ));
    }
    List<Response<dynamic>> list = await Client().putObjects(assetList);
    List<String> urlList = [];
    for (var item in list) {
      urlList.add("$imgUrl${item.realUri.path}");
    }
    progressCallback?.call(list.length);
    return urlList;
  }

  /// 压缩图片（优化内存管理）
  static Future<File?> compressImage(File file) async {
    try {
      final fileSize = await file.length();
      if (fileSize < 1 * 1024 * 1024) return file;

      final quality = _calculateQuality(fileSize);
      final result = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        "${(await getTemporaryDirectory()).path}/${DateTime.now().millisecondsSinceEpoch}.jpg",
        quality: quality,
        minWidth: 1920,
        minHeight: 1080,
        autoCorrectionAngle: false,
      );

      return result != null ? File(result.path) : null;
    } catch (e) {
      return file; // 压缩失败返回原文件
    }
  }

  static int _calculateQuality(int fileSize) {
    if (fileSize > 10 * 1024 * 1024) return 65;
    if (fileSize > 5 * 1024 * 1024) return 75;
    if (fileSize > 3 * 1024 * 1024) return 80;
    return 85;
  }
}