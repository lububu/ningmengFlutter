/// 音频播放工具类
import 'dart:async';
import 'dart:async';
import 'dart:ui';
import 'dart:ui';

import 'package:audioplayers/audioplayers.dart';
import 'package:audioplayers/audioplayers.dart';

import '../utils/my_sp_util.dart';
import '../utils/my_sp_util.dart';

/// 音频播放工具类
class AudioPlayerUtil {
  static final AudioPlayer _soundPlayer = AudioPlayer(); // 专用于音效

  // 背景音乐回调
  static VoidCallback? _onSoundCompleted;

  static StreamSubscription? _soundCompleteSubscription;

  AudioPlayerUtil._();

  static void _initializeSoundPlayer() {
    _soundPlayer.setAudioContext(AudioContext(
      iOS: AudioContextIOS(
        category: AVAudioSessionCategory.playback,
      ),
      android: const AudioContextAndroid(
        contentType: AndroidContentType.sonification,
        usageType: AndroidUsageType.media,
        audioFocus: AndroidAudioFocus.gainTransient,
      ),
    ));
    _soundCompleteSubscription?.cancel();
    _soundCompleteSubscription = _soundPlayer.onPlayerComplete.listen((_) {
      _onSoundCompleted?.call();
    });
  }

  static void setOnSoundCompleted(VoidCallback? callback) {
    _onSoundCompleted = callback;
  }

  /// 播放本地音频
  static Future<void> play(String path,
      {ReleaseMode releaseMode = ReleaseMode.release}) async {
    if (!MySPUtil.get("is_music_sound")) {
      return;
    }
    await stopType();
    _initializeSoundPlayer();
    _soundPlayer.setReleaseMode(releaseMode);
    try {
      await _soundPlayer.play(AssetSource(path));
    } catch (e) {
      print('播放失败: $e');
    }
  }

  /// 播放网络音频
  static Future<void> playUrl(String url,
      {ReleaseMode releaseMode = ReleaseMode.stop}) async {
    if (!MySPUtil.get("is_music_sound")) {
      return;
    }
    await stopType();
    _initializeSoundPlayer();
    _soundPlayer.setReleaseMode(releaseMode);

    try {
      await _soundPlayer.play(UrlSource(url));
    } catch (e) {
      print('播放失败: $e');
    }
  }

  /// 停止特定类型音频
  static Future<void> stopType() async {
    try {
      await _soundPlayer.stop();
    } catch (e) {
      print('停止失败: $e');
    }
  }

  /// 释放资源
  static void dispose() {
    _soundCompleteSubscription?.cancel();
    _soundPlayer.dispose();
    _onSoundCompleted = null;
  }
}
