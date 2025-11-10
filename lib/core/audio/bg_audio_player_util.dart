import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';

import '../utils/my_sp_util.dart';

/// 音频播放工具类
class BgMusicHelper {
  static final AudioPlayer _bgPlayer = AudioPlayer(); // 专用于背景音乐

  BgMusicHelper._();

  static var _inMainPage = true;

  /// 播放本地音频
  static Future<void> play(
      {String path = "audio/bg/default_music.mp3",
      bool fromMain = true}) async {
    print("音乐:${fromMain}  ${_inMainPage}");
    if (!fromMain && !_inMainPage) {
      return;
    }
    if (fromMain) {
      _inMainPage = fromMain;
    }
    if (!MySPUtil.get("is_music_bg")) {
      return;
    }
    if (_bgPlayer.state == PlayerState.playing) {
      return;
    }

    _bgPlayer.setReleaseMode(ReleaseMode.loop);
    _bgPlayer.setAudioContext(AudioContext(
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
      await _bgPlayer.play(AssetSource(path));
    } catch (e) {}
  }

  /// 停止特定类型音频
  static Future<void> stop({ bool fromMain = true}) async {
    print("音乐 stop:${fromMain}  ${_inMainPage}");
    if (fromMain) {
      _inMainPage = false;
    }
    try {
      await _bgPlayer.stop();
    } catch (e) {
      print('停止失败: $e');
    }
  }

  /// 释放资源
  static void dispose() {
    _bgPlayer.dispose();
  }
}
