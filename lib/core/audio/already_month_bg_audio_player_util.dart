import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';

import '../utils/my_sp_util.dart';

/// 音频播放工具类-满月背景
class AlreadyMonthBgAudioPlayerUtil {
  static final AudioPlayer _alreadyMonthBgPlayer = AudioPlayer(); // 专用于满月背景音乐

  AlreadyMonthBgAudioPlayerUtil._();

  static var _inMainPage = true;

  /// 播放本地音频
  static Future<void> play(
      {String path = "audio/already_month_bg/already_month_bg.mp3",
      bool fromMain = true}) async {
    print("音乐:${fromMain}  ${_inMainPage}");
    if (!fromMain && !_inMainPage) {
      return;
    }
    if (fromMain) {
      _inMainPage = fromMain;
    }

    if (_alreadyMonthBgPlayer.state == PlayerState.playing) {
      return;
    }

    _alreadyMonthBgPlayer.setReleaseMode(ReleaseMode.loop);
    _alreadyMonthBgPlayer.setAudioContext(AudioContext(
      iOS: AudioContextIOS(
        category: AVAudioSessionCategory.playback,
      ),
      android: const AudioContextAndroid(
        contentType: AndroidContentType.music,
        usageType: AndroidUsageType.media,
        audioFocus: AndroidAudioFocus.gain,
      ),
    ));
    try {
      await _alreadyMonthBgPlayer.play(AssetSource(path));
    } catch (e) {
      print("播放报错了${e.toString()}");
    }
  }

  /// 停止特定类型音频
  static Future<void> stop({ bool fromMain = true}) async {
    print("音乐 stop:${fromMain}  ${_inMainPage}");
    if (fromMain) {
      _inMainPage = false;
    }
    try {
      await _alreadyMonthBgPlayer.stop();
    } catch (e) {
      print('停止失败: $e');
    }
  }

  /// 释放资源
  static void dispose() {
    _alreadyMonthBgPlayer.dispose();
  }
}
