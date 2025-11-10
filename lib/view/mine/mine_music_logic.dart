import 'package:get/get.dart';
import 'package:mika/core/audio/bg_audio_player_util.dart';

import '../../core/audio/audio_player_util.dart';
import '../../core/utils/my_sp_util.dart';
import '../../utils/Analytics.dart';
import 'mine_music_state.dart';

class MineMusicLogic extends GetxController {
  final MineMusicState state = MineMusicState();

  @override
  void onInit() {
    super.onInit();
    final isMusicBg = MySPUtil.get("is_music_bg");
    final isMusicSound = MySPUtil.get("is_music_sound");
    final isReport = MySPUtil.get("is_report");
    if(null == isReport){
      MySPUtil.set("is_report","is_report");
      ssUserSet({"user_bgm": true});
    }

    state.isMusicBg.value = isMusicBg;
    state.isMusicSound.value = isMusicSound;
  }

  /// 开关背景音乐
  void changeMusicBg() {
    MySPUtil.set("is_music_bg",!state.isMusicBg.value);
    state.isMusicBg.value = !state.isMusicBg.value;
    ssUserSet({"user_bgm": state.isMusicBg.value});
  }

  /// 开关音效
  void changeMusicSound() {
    MySPUtil.set("is_music_sound", !state.isMusicSound.value);
    state.isMusicSound.value = !state.isMusicSound.value;
  }
}
