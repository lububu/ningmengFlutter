import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';

import '../utils/my_sp_util.dart';

/// 音频播放工具类-满周背景
class AlreadyWeekBgAudioPlayerUtil {
  static final AudioPlayer _alreadyWeekBgPlayer = AudioPlayer(); // 专用于满周背景音乐

  AlreadyWeekBgAudioPlayerUtil._();

  static var _inMainPage = true;

  /// 播放本地音频
  static Future<void> play(
      {String path = "audio/already_week_bg/already_week_bg.mp3",
      bool fromMain = true}) async {
    print("音乐:${fromMain}  ${_inMainPage}");
    if (!fromMain && !_inMainPage) {
      return;
    }
    if (fromMain) {
      _inMainPage = fromMain;
    }

    if (_alreadyWeekBgPlayer.state == PlayerState.playing) {
      return;
    }

    _alreadyWeekBgPlayer.setReleaseMode(ReleaseMode.loop);
    _alreadyWeekBgPlayer.setAudioContext(AudioContext(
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
      await _alreadyWeekBgPlayer.play(AssetSource(path));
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
      await _alreadyWeekBgPlayer.stop();
    } catch (e) {
      print('停止失败: $e');
    }
  }

  /// 释放资源
  static void dispose() {
    _alreadyWeekBgPlayer.dispose();
  }
}
