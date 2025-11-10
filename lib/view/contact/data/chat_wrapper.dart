import 'package:rongcloud_im_wrapper_plugin/rongcloud_im_wrapper_plugin.dart';

class ChatWrapper{
  final String date;
  //聊天消息列表
  final List<RCIMIWMessage> messages = <RCIMIWMessage>[];
  ChatWrapper(this.date);

}