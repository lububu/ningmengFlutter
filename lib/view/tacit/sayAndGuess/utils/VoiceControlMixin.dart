import 'package:flutter_sound/flutter_sound.dart';
import 'package:get/get.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

mixin class VoiceControlMixin {
  var audioPlayMessageId = Rx<RCIMIWMessage?>(null);

  FlutterSoundPlayer? mAudioPlayer;

  initPlayer() async {
    mAudioPlayer ??= FlutterSoundPlayer();
    await mAudioPlayer!.openPlayer();
  }

  disposePlayer() async {
    await mAudioPlayer?.closePlayer();
    mAudioPlayer = null;
  }

  playAudio(String uri, RCIMIWMessage message) async {
    await stopAudio();
    await mAudioPlayer!.startPlayer(
        fromURI: uri,
        codec: Codec.aacADTS,
        whenFinished: () {
          audioPlayMessageId.value = null;
        });
    audioPlayMessageId.value = message;
  }

  stopAudio() async {
    audioPlayMessageId.value = null;
    if (mAudioPlayer!.isPlaying) {
      await mAudioPlayer!.stopPlayer();
    }
  }
}
