import 'dart:convert';

import 'package:crypto/crypto.dart' as crypto;
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter/foundation.dart';

class AesUtil {
  //AES是加密方式 ECB是工作模式 Pkcs7Padding是填充模式
  static const KEY = ")O[NA]1,AF}+efcaj{+oESb9d8>Z'e7C";

  static String encode(String source, String encryptKey) {
    final keyStr = encryptKey.isEmpty ? KEY : encryptKey;
    try {
      final key = encrypt.Key.fromUtf8(keyStr);
      final iv = encrypt.IV.fromLength(16); // 生成全零 IV（与原 Kotlin 代码行为一致）

      final encrypter = encrypt.Encrypter(encrypt.AES(key, mode: encrypt.AESMode.ecb));
      final encrypted = encrypter.encrypt(source);

      return encrypted.base64;
    } catch (e) {
      print("Encryption error: $e");
      return "";
    }
  }

  static String decode(String source, {String? encryptKey}) {
    try {
      final keyStr =
          encryptKey == null || encryptKey.isEmpty ? KEY : encryptKey;
      final key = encrypt.Key.fromUtf8(keyStr);
      final iv = encrypt.IV.fromLength(16);
      final encrypter = encrypt.Encrypter(encrypt.AES(key,
          mode: encrypt.AESMode.ecb));
      return encrypter.decrypt64(source);
    } catch (e) {
      if (kDebugMode) print(e);
    }
    return source;
  }
}

class MD5Util {
  static String hexString(List<int> source) {
    if (source.isEmpty) {
      return '';
    }

    return base64Encode(source).replaceAll('/', '').toUpperCase();
  }

  static encodeByMD5(String algorithmStr) {
    if (algorithmStr.isEmpty) {
      return null;
    }

    final bytes = utf8.encode(algorithmStr);
    var digest = crypto.md5.convert(bytes);
    return hexString(digest.bytes);
  }

  static createUrlSign(String url, String encryptKey) {
    if (url.isEmpty) {
      return url;
    }

    Map<String, String> hashMap = {};
    int index = url.indexOf('?');
    if (index >= 0) {
      String queryParameters = url.substring(index + 1);
      List<String> keyValuePairs = queryParameters.split('&');
      for (String pair in keyValuePairs) {
        if (pair.contains('sign')) {
          continue;
        }
        List<String> keyAndValue = pair.split('=');
        if (keyAndValue.length >= 2) {
          hashMap[keyAndValue[0]] = keyAndValue[1];
        }
      }
    }

    List<MapEntry<String, String>> sortedEntries = List.of(hashMap.entries)
      ..sort((a, b) => a.key.compareTo(b.key));

    StringBuffer stringBuffer = StringBuffer();
    for (MapEntry<String, String> entry in sortedEntries) {
      stringBuffer.write(Uri.decodeFull(entry.value));
    }
    final keyStr =
        encryptKey.isEmpty ? "ISt^OV1Z6Hao6sJ!S9s!2Fq3OhE5R@2x" : encryptKey;
    stringBuffer.write(keyStr); // 末尾追加key

    return encodeByMD5(stringBuffer.toString());
  }
}
