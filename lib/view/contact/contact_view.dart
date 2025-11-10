import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/permission/permission_util.dart';
import 'package:mika/core/picker/photo_picker.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/dialog/select_img.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/view/contact/contact_state.dart';
import 'package:mika/view/contact/data/chat_items/chat_text_message.dart';
import 'package:mika/view/contact/data/message_wrapper.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vibration/vibration.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

import '../../constant/ColorUtil.dart';
import '../../core/utils/my_toast_util.dart';
import '../../utils/text_input_limit.dart';
import '../../utils/utils.dart';
import '../widgets/audio_record.dart';
import 'contact_logic.dart';

class ContactPage extends StatelessWidget {
  ContactPage({super.key});

  final ContactLogic contactLogic = Get.put(ContactLogic());
  final ContactState state = Get.find<ContactLogic>().state;
  final UserManager userCenter = Get.find<UserManager>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      body: PopScope(
          onPopInvokedWithResult: (bool didPop, __) async {
            if (didPop) {
              return;
            }
            print("contact_logic_aweligha;weg");
            contactLogic.backPress();
          },
          canPop: false,
          child: Stack(
            alignment: Alignment.topCenter,
            fit: StackFit.expand,
            children: [
              Image.asset(
                assetPath("gird_bg.webp"),
                fit: BoxFit.fitWidth,
              ),
              Column(
                children: [
                  _buildToolBar(context),
                  _createMessageContent(context),
                  _buildInputArea(context),
                  Obx(() => Container(
                        child: state.showEmojiPicker.value
                            ? _buildEmojiPicker()
                            : null,
                      )),
                ],
              ),
              Positioned(
                top: state.statusBarHeight.value + 35.w,
                child: Obx(() =>
                    ((userCenter.rxUser?.value?.mika?.auto_destroy_time ?? 0) >
                            0)
                        ? Container(
                            width: 100.w,
                            height: 22.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                color: const Color(0xffFEDC9A),
                                border: Border.all(color: Colors.white),
                                boxShadow: const [
                                  BoxShadow(
                                      color: Color(0xffFEDC9A),
                                      offset: Offset(0, 3),
                                      blurRadius: 12)
                                ],
                                borderRadius: BorderRadius.circular(15)),
                            child: const Text(
                              "自动清理开启中",
                              style: TextStyle(
                                  color: Color(0xff846065), fontSize: 11),
                            ),
                          )
                        : SizedBox()),
              ),
              Obx(() => AnimatedPositioned(
                  top: state.statusBarHeight.value + 80.w,
                  right: state.showUnReadCount.value ? 0 : -100.w,
                  duration: const Duration(milliseconds: 300),
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 95.w,
                      height: 33.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: const Color(0xffFEDC9A),
                          border: Border.all(color: Colors.white),
                          boxShadow: const [
                            BoxShadow(
                                color: Color(0xffFEDC9A),
                                offset: Offset(0, 3),
                                blurRadius: 12)
                          ],
                          borderRadius: BorderRadius.circular(15)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "${state.unReadCount.value}条哔哔",
                            style: const TextStyle(
                                color: Color(0xffC3860F), fontSize: 12),
                          )
                        ],
                      ),
                    ),
                  ))),
              Obx(() {
                if (state.canShowNotificationPermission.value &&
                    !state.hasNotificationPermission.value) {
                  return Positioned(
                      left: 33.w,
                      right: 33.w,
                      top: state.statusBarHeight.value + 58.w,
                      child: Container(
                        height: 68.w,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                            color: Color(0xffebbd72),
                            borderRadius:
                                BorderRadius.all(Radius.circular(15))),
                        child: GestureDetector(
                          onTap: () {
                            contactLogic.requestNotificationPermission();
                          },
                          child: const Text(
                            "未打开通知权限，ta找你哗哗的时候你\n看不到呦 >>",
                            style: TextStyle(
                                color: Color(0xff7c565b),
                                fontFamily: FontFamily.jcytFont,
                                fontWeight: FontWeight.w700,
                                fontSize: 14),
                          ),
                        ),
                      ));
                } else {
                  return const SizedBox();
                }
              }),
              Obx(() {
                return state.showAudioRecord.value
                    ? AudioRecordWidget(
                        logic: contactLogic.audioRecordLogic,
                      )
                    : const SizedBox();
              }),
            ],
          )),
    );
  }

  Widget _createMessage(MessageWrapper message) {
    return message.createWidget();
  }

  Widget _createMessageContent(BuildContext context) {
    return Expanded(
        child: GestureDetector(
      onTap: () => contactLogic.hideKeyboard(),
      child: Container(
        color: Colors.transparent,
        margin: EdgeInsets.only(top: 10.w, bottom: 10.w),
        child: LayoutBuilder(builder: (context, cons) {
          final maxHeight = cons.maxHeight;
          return Obx(() => Container(
                alignment: Alignment.topCenter,
                child: ListView.builder(
                    shrinkWrap: true,
                    reverse: true,
                    padding: EdgeInsets.zero,
                    controller: contactLogic.scrollController,
                    itemCount: state.messageGroups.length,
                    itemBuilder: (context, index) {
                      return buildGroup(index, maxHeight);
                    }),
              ));
        }),
      ),
    ));
  }

  Widget buildGroup(int index, double maxHeight) {
    final group = state.messageGroups[index];
    print("buildGroup:${index}");
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        DateWidget(time: group.timeStamp),
        Container(
          alignment: Alignment.topCenter,
          constraints: BoxConstraints(
            minHeight: group.isToday() ? (maxHeight - 50.w) : 0,
          ),
          child: group.messageList.isNotEmpty
              ? buildDayList(group.messageList)
              : SizedBox(
                  height: (maxHeight - 50.w),
                  child: _buildEmptyState(),
                ),
        )
      ],
    );
  }

  Widget buildDayList(List<MessageWrapper> messages) {
    return ListView.builder(
        shrinkWrap: true,
        reverse: true,
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: messages.length,
        itemBuilder: (context, index) {
          return _createMessage(messages[index]);
        });
  }

//  无数据装填
  Widget _buildEmptyState() {
    return Container(
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 22.w,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 19.w),
              child: Image(
                  width: 156.w,
                  height: 159.w,
                  fit: BoxFit.fill,
                  image: AssetImage('assets/images/chat_no_message_icon.webp')),
            ),
            Obx(() => Text(
                  state.emptyWord.value,
                  style: const TextStyle(
                      fontSize: 14,
                      fontFamily: FontFamily.jcytFont,
                      fontWeight: FontWeight.w600,
                      color: ColorUtil.color_846065),
                )),
          ],
        ));
  }

//  输入内容部分
  Widget _buildInputArea(BuildContext context) {
    return Container(
      padding:
          EdgeInsets.only(left: 18.w, top: 16.w, right: 18.w, bottom: 20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16), topRight: Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 3,
          ),
        ],
      ),
      child: Obx(() => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 8.w,
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                      child: Container(
                    padding: EdgeInsets.all(7.w),
                    constraints: BoxConstraints(minHeight: 41.w),
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.fill,
                            centerSlice: const Rect.fromLTRB(60, 10, 200, 30),
                            image: AssetImage(
                              assetPath("chat_input_bg.png"),
                            ))),
                    child: Row(
                      spacing: 8.w,
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            state.inputTypeKeyboard.value =
                                !state.inputTypeKeyboard.value;
                            if (!state.inputTypeKeyboard.value) {
                              state.showEmojiPicker.value = false;
                            }
                          },
                          child: Obx(() => state.inputTypeKeyboard.value
                              ? Image.asset(
                                  width: 28.w,
                                  height: 28.w,
                                  assetPath("input_type_mic.webp"))
                              : Image.asset(
                                  width: 28.w,
                                  height: 28.w,
                                  assetPath("input_type_keyboard.webp"))),
                        ),
                        Expanded(
                          child: Obx(() => state.inputTypeKeyboard.value
                              ? Container(
                                  // constraints: BoxConstraints(maxHeight: 28.w),
                                  alignment: Alignment.center,
                                  child: TextField(
                                    textAlignVertical: TextAlignVertical.top,
                                    controller: contactLogic.textController,
                                    focusNode: contactLogic.focusNode,
                                    maxLength: 300,
                                    cursorWidth: 2,
                                    textAlign: TextAlign.start,
                                    cursorHeight: 18,
                                    cursorRadius: const Radius.circular(1),
                                    cursorColor: const Color(0xFFF8CC84),
                                    inputFormatters: [LengthFormatter(300)],
                                    decoration: const InputDecoration(
                                      hintText: '聊点什么呢...',
                                      counterText: "",
                                      hintStyle:
                                          TextStyle(color: Color(0xFFC4ACAD)),
                                      border: OutlineInputBorder(),
                                      enabledBorder: InputBorder.none,
                                      focusedBorder: InputBorder.none,
                                      isCollapsed: true,
                                      contentPadding:
                                          EdgeInsets.symmetric(vertical: 4),
                                    ),
                                    maxLines: 5,
                                    minLines: 1,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Color(0xFF6C6058),
                                    ),
                                    onSubmitted: contactLogic.handleSendMessage,
                                  ),
                                )
                              : GestureDetector(
                                  onPanDown: (_) {
                                    contactLogic.startAudioRecord();
                                  },
                                  onPanUpdate: (detail) async {
                                    final cancel =
                                        detail.localPosition.dy < -100;
                                    if (cancel !=
                                        contactLogic.audioRecordLogic
                                            .cancelAction.value) {
                                      contactLogic.audioRecordLogic.cancelAction
                                          .value = cancel;
                                      if (await Vibration.hasVibrator() ==
                                          true) {
                                        Vibration.vibrate(duration: 50);
                                      }
                                    }
                                  },
                                  onPanEnd: (_) {
                                    contactLogic.stopAudioRecord();
                                  },
                                  onPanCancel: () {},
                                  child: Container(
                                    height: 28.w,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: const Color(0xFFF2ECE2),
                                        borderRadius:
                                            BorderRadius.circular(16)),
                                    child: const Text(
                                      "按住说话",
                                      style: TextStyle(
                                          fontSize: 14,
                                          color: Color(0xFF6C6058)),
                                    ),
                                  ),
                                )),
                        ),
                        GestureDetector(
                          onTap: contactLogic.toggleEmojiPicker,
                          child: Obx(() => Image(
                                image: AssetImage(
                                  state.showEmojiPicker.value
                                      ? 'assets/images/chat_keyboard_img.png'
                                      : 'assets/images/chat_icon_img.png',
                                ),
                                // onPressed: contactLogic.toggleEmojiPicker,
                              )),
                        ),
                        GestureDetector(
                          onTap: () => _showImageSelectDialog(context),
                          child: const Image(
                            image: AssetImage(
                              'assets/images/chat_icon_photo.png',
                            ),
                            // onPressed: contactLogic.toggleEmojiPicker,
                          ),
                        ),
                      ],
                    ),
                  )),
                  GestureDetector(
                    onTap: () => contactLogic
                        .handleSendMessage(contactLogic.textController.text),
                    child: Obx(() => Image.asset(
                          width: 68.w,
                          height: 41.w,
                          fit: BoxFit.fill,
                          state.canSend.value
                              ? 'assets/images/mine_feedback_send_btn_yes_img.png'
                              : "assets/images/mine_feedback_send_btn_not_img.png",
                        )),
                  ),
                ],
              ),
              if (state.quoteMessage.value != null)
                Container(
                    width: 262.w,
                    height: 24.w,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.w),
                        color: const Color(0xFFFFF3DB)),
                    margin: EdgeInsets.only(top: 8.w),
                    padding: EdgeInsets.only(
                      right: 2.w,
                      left: 8.w,
                    ),
                    child: Row(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 220.w,
                            child: Text(state.quoteMessageText.value,
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF7D565B),
                                )),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              state.quoteMessage.value = null;
                              state.quoteMessageText.value = "";
                            },
                            child: Container(
                              padding: EdgeInsets.all(4.w),
                              child: Image(
                                  width: 16.w,
                                  height: 16.w,
                                  fit: BoxFit.fill,
                                  image: const AssetImage(
                                      "assets/images/main_pull_down_close.png")),
                            ),
                          )
                        ]))
            ],
          )),
    );
  }

  Widget _buildEmojiPicker() {
    return Container(
      height: 327,
      color: Colors.white,
      child: GridView.builder(
        padding: const EdgeInsets.only(left: 18, right: 18, bottom: 10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemCount: state.emojis.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => contactLogic.addEmoji(state.emojis[index]),
            child: AspectRatio(
              aspectRatio: 1,
              child: CachedNetworkImage(
                imageUrl: state.emojis[index]["image"],
                errorWidget: (context, url, error) =>
                   Container(
                     alignment: Alignment.center,
                     child:  Image.asset(
                       width: 44.w,
                       height: 44.w,
                       assetPath("default_img.webp")),),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildToolBar(BuildContext context) {
    return Stack(
      children: [
        AnimatedOpacity(
          opacity: state.toolBarAlpha.value,
          duration: const Duration(milliseconds: 250),
          child: Container(
            color: Colors.white,
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: state.statusBarHeight.value),
          height: 44.h,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                  left: 0,
                  child: GestureDetector(
                    onTap: () {
                      contactLogic.backPress();
                    },
                    child: Container(
                      padding: EdgeInsets.all(9.w),
                      color: Colors.transparent,
                      alignment: Alignment.centerLeft,
                      child: Image.asset(
                        assetPath('appbar_back.png'),
                        width: 26.w,
                        height: 26.w,
                        fit: BoxFit.fill,
                      ),
                    ),
                  )),
              Center(
                child: Container(
                  width: 200.w,
                  alignment: Alignment.center,
                  child: Text(
                    userCenter.user?.other_user?.name ?? "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: FontFamily.jcytFont,
                        color: ColorUtil.color_846065),
                  ),
                ),
              ),
              Positioned(
                right: 10.w,
                top: 4.w,
                bottom: 4.w,
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () => {contactLogic.showReportDialog(context)},
                  child: Container(
                    padding: EdgeInsets.all(6.w),
                    height: 44.h,
                    alignment: Alignment.centerRight,
                    color: Colors.transparent,
                    child: Image.asset(
                      assetPath('setting_icon.png'),
                      width: 24.w,
                      height: 24.w,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }

  _showImageSelectDialog(BuildContext context) {
    Get.bottomSheet(
      enableDrag: false,
      PopScope(
        canPop: true,
        child: SelectImg(onResult: (type) {
          if (type == 0) {
            _showImagePicker(context);
          } else {
            _takePhotoPicker(context);
          }
        }),
      ),
    );
  }

  _takePhotoPicker(BuildContext ctx) async {
    if (Platform.isIOS) {
      final permissionResult =
          await PermissionUtil.invokePermission(Permission.camera);
      if (permissionResult) {
        _takePhoto(ctx);
      }
    } else {
      Permission permission;
      final deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        permission = Permission.photos;
      } else {
        permission = Permission.storage;
      }

      showPublicPermissionDialog(Get.context!, '“Mika”想访问你的相机和相册以用于哔哔发送图片', '',
          '', false, () {}, () {});

      int permissionMilliseconds = 0;
      final results = await PermissionUtil.timeInvokePermissions(
        [Permission.camera, permission],
        onTime: (time) => permissionMilliseconds = time,
      );

      bool cameraGranted = results[Permission.camera] ?? false;
      bool storageOrPhotoGranted = results[permission] ?? false;

      if (cameraGranted && storageOrPhotoGranted) {
        closePublicPermissionDialog();
        _takePhoto(ctx);
      } else {
        if (permissionMilliseconds < 500) {
          showPublicPermissionDialog(
              Get.context!, '“Mika”想访问你的相机和相册以用于哔哔发送图片', '不允许', '去设置', true,
              () {
            closePublicPermissionDialog();
          }, () {
            if (Platform.isIOS) {
              SettingManager.openAppSettings();
            }
            if (Platform.isAndroid) {
              openAppSettings();
            }
            closePublicPermissionDialog();
            contactLogic.destroyMessage();
          });
        } else {
          closePublicPermissionDialog();
          if (!cameraGranted) {
            MyToastUtil.showFormalToast('获取相机权限失败辣~');
          }
          if (!storageOrPhotoGranted) {
            MyToastUtil.showFormalToast('获取相册权限失败辣~');
          }
        }
      }
    }
  }

  // 显示图片选择弹窗
  _showImagePicker(BuildContext ctx) async {
    if (Platform.isIOS) {
      final permissionResult =
          await PermissionUtil.invokePermission(Permission.photos);
      if (permissionResult) {
        _selectImg(ctx);
        return;
      }

      final permissionResult1 =
          await PermissionUtil.invokePermission(Permission.photosAddOnly);
      if (permissionResult1) {
        _selectImg(ctx);
        return;
      }
    } else {
      Permission permission;
      final deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        permission = Permission.photos;
      } else {
        permission = Permission.storage;
      }

      showPublicPermissionDialog(
          Get.context!, '“Mika”想访问你的相册以用于哔哔发送图片', '', '', false, () {}, () {});

      int permissionMilliseconds = 0;
      final isGranted = await PermissionUtil.timeInvokePermission(
        permission,
        onTime: (time) => permissionMilliseconds = time,
      );
      if (isGranted) {
        closePublicPermissionDialog();
        _selectImg(ctx);
      } else {
        if (permissionMilliseconds < 500) {
          showPublicPermissionDialog(
              Get.context!, '“Mika”想访问你的相册以用于哔哔发送图片', '不允许', '去设置', true, () {
            closePublicPermissionDialog();
          }, () {
            if (Platform.isIOS) {
              SettingManager.openAppSettings();
            }
            if (Platform.isAndroid) {
              openAppSettings();
            }
            closePublicPermissionDialog();
            contactLogic.destroyMessage();
          });
        } else {
          closePublicPermissionDialog();
          MyToastUtil.showFormalToast('获取权限失败辣~');
        }
      }
    }
  }

  //拍照
  _takePhoto(BuildContext ctx) async {
    final AssetEntity? entity = await CameraPicker.pickFromCamera(ctx);
    final file = await entity?.file;
    final imgPath = file?.path;
    if (imgPath?.isNotEmpty == true) {
      contactLogic.sendImgMessage(imgPath!);
    }
  }

  //  选择图片
  _selectImg(BuildContext ctx) async {
    final result = await PickerPhotoUtils.pickerPhoto(context: ctx);
    final imgPath = result.firstOrNull?.path;
    if (imgPath?.isNotEmpty == true) {
      contactLogic.sendImgMessage(imgPath!);
    }
  }
}
