import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:mika/view/tacit/sayAndGuess/utils/VoiceControlMixin.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import '../../../contact/data/chat_items/message_type.dart';
import '../chat_items/chat_audio_message.dart';
import '../chat_items/chat_emoji_message.dart';
import '../chat_items/chat_guess_result_message.dart';
import '../chat_items/chat_img_message.dart';
import '../chat_items/chat_say_and_guess_result_message.dart';
import '../chat_items/chat_text_message.dart';
import '../chat_items/service_chat_audio_message.dart';
import '../chat_items/service_chat_guess_result_message.dart';
import '../chat_items/service_chat_img_message.dart';
import '../chat_items/service_chat_text_message.dart';
import '../chat_items/service_say_and_guess_result_message.dart';

class ChatFactory {
  ///创建消息列表
  static Widget createActMessageWidget(RCIMIWMessage message,
      {RCIMIWMessage? lastMessage,
      VoiceControlMixin? voiceControl,
      bool showReadSataus = true}) {
    switch (message.messageType) {
      case RCIMIWMessageType.text:
        {
          return ActChatTextMessage(message as RCIMIWTextMessage,
              lastMessage: lastMessage);
        }
      case RCIMIWMessageType.image:
        {
          return ActChatImageMessage(message as RCIMIWImageMessage,
              lastMessage: lastMessage);
        }
      case RCIMIWMessageType.voice:
        return ActChatAudioMessage(
          message as RCIMIWVoiceMessage,
          lastMessage: lastMessage,
          voiceControl: voiceControl,
        );
      case RCIMIWMessageType.custom:
        {
          final customMessage = message as RCIMIWCustomMessage;
          if (message.identifier == EMOJI_MESSAGE) {
            return ActChatEmojiMessage(customMessage, lastMessage: lastMessage);
          } else if (message.identifier == CUSTOM_MESSAGE_ANSWER) {
            return ActChatGuessResultMessage(customMessage,
                lastMessage: lastMessage);
          } else if (message.identifier == CUSTOM_MESSAGE_SERVICE) {
            return _createServiceMessage(customMessage,
                lastMessage: lastMessage,
                voiceControl: voiceControl,
                showReadSataus: showReadSataus);
          } else if (message.identifier == CUSTOM_MESSAGE_ANSWER_FOR_SAY) {
            return SayAndGuessResultMessage(customMessage,
                lastMessage: lastMessage);
          }
          return const SizedBox();
        }
      default:
        {
          return const SizedBox();
        }
    }
  }

  static Widget _createServiceMessage(RCIMIWCustomMessage message,
      {RCIMIWMessage? lastMessage,
      VoiceControlMixin? voiceControl,
      bool showReadSataus = true}) {
    final type = message.fields?["type"];
    final context = message.fields?["context"];
    final contextJson = jsonDecode(context);
    switch (type) {
      case "RC:TxtMsg":
        return ActChatTextMessageForService(
          message,
          lastMessage: lastMessage,
          showReadStatus: showReadSataus,
        );
        break;
      case "RC:ImgMsg":
        return ChatImageMessageForService(
          message,
          lastMessage: lastMessage,
          showReadStatus: showReadSataus,
        );
        break;
      case "RC:IWNormalMsg":
        final msgFields = contextJson["msgFields"] as Map;
        if (contextJson["msgType"] == EMOJI_MESSAGE) {
          message.fields?["emoji"] = msgFields["emoji"];
          return ActChatEmojiMessage(
            message,
            lastMessage: lastMessage,
            showReadStatus: showReadSataus,
          );
        } else if (contextJson["msgType"] == CUSTOM_MESSAGE_ANSWER) {
          return ActChatGuessResultMessageForService(
            message,
            lastMessage: lastMessage,
            showReadStatus: showReadSataus,
          );
        } else if (contextJson["msgType"] == CUSTOM_MESSAGE_ANSWER_FOR_SAY) {
          return ServiceSayAndGuessResultMessage(
            message,
            lastMessage: lastMessage,
          );
        }
        return const SizedBox();
        break;
      case "RC:HQVCMsg":
        return ActChatAudioMessageForService(message,
            voiceControl: voiceControl, lastMessage: lastMessage);
      default:
        return const SizedBox();
    }
  }
}
