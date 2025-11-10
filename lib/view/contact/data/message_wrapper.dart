import 'package:flutter/cupertino.dart';
import 'package:mika/core/extends/date_time.dart';
import 'package:mika/view/contact/data/chat_items/chat_audio_message.dart';
import 'package:mika/view/contact/data/chat_items/chat_emoji_message.dart';
import 'package:mika/view/contact/data/chat_items/chat_text_message.dart';
import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

import 'chat_items/chat_img_message.dart';
import 'chat_items/chat_recall_message.dart';
import 'chat_items/message_type.dart';

class MessageGroup {
  final List<MessageWrapper> messageList = [];
  late String date;
  final int timeStamp;

  MessageGroup(this.timeStamp) {
    date = DateTime.fromMillisecondsSinceEpoch(timeStamp)
        .formatDateTime(partten: "yyyy-MM-dd");
  }
  bool isToday(){
    return DateTime.fromMillisecondsSinceEpoch(timeStamp).isToday();
  }

  bool putMessage(MessageWrapper message,{bool append = true}) {
    final sendTime = message.message.sentTime??0;
   if (sendTime<=0) {
     return false;
   }
    final time = DateTime.fromMillisecondsSinceEpoch(sendTime);
    final sameDay = time.sameDay(DateTime.fromMillisecondsSinceEpoch(timeStamp));
    if (sameDay) {
      if (append) {
        messageList.add(message);
      }else{
        messageList.insert(0, message);
      }
    }
    return sameDay;
  }
}

class MessageWrapper {
  ///消息
  final RCIMIWMessage message;

  ///引用消息
  final RCIMIWMessage? referenceMessage;

  MessageWrapper(this.message, {this.referenceMessage});

  Widget createWidget() {
    switch (message.messageType) {
      case RCIMIWMessageType.text:
        {
          return ChatTextMessage(message as RCIMIWTextMessage,
              referenceMessage: referenceMessage);
        }
      case RCIMIWMessageType.recall:
        {
          return RecallMessage(message as RCIMIWRecallNotificationMessage,
              referenceMessage: referenceMessage);
        }

      case RCIMIWMessageType.image:
        {
          return ChatImageMessage(message as RCIMIWImageMessage,
              referenceMessage: referenceMessage);
        }
      case RCIMIWMessageType.voice:
        return ChatAudioMessage(message as RCIMIWVoiceMessage,
            referenceMessage: referenceMessage);
      case RCIMIWMessageType.custom:
        {
          final customMessage = message as RCIMIWCustomMessage;
          if (customMessage.identifier == EMOJI_MESSAGE) {
            return ChatEmojiMessage(customMessage,
                referenceMessage: referenceMessage);
          } else {
            return const SizedBox();
          }
        }
      default:
        {
          return const SizedBox();
        }
    }
  }
}
