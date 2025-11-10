import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/bean/spend_fish_bean.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/main.dart';
import 'package:mika/view/tacit/actAndGuess/utils/chatFactory.dart';
import 'package:mika/view/tacit/sayAndGuess/state.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vibration/vibration.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

import '../../../core/permission/permission_util.dart';
import '../../../core/picker/photo_picker.dart';
import '../../../core/utils/my_toast_util.dart';
import '../../../dialog/public_dialog.dart';
import '../../../dialog/select_img.dart';
import '../../../user/user_center.dart';
import '../../../utils/text_input_limit.dart';
import '../../../utils/utils.dart';
import '../../widgets/audio_record.dart';
import 'logic.dart';

///@desc 你说我猜页面
///@user zchso
///@date 2025/6/16 14:13
class SayAndGuessPage extends StatelessWidget {
  SayAndGuessPage({Key? key}) : super(key: key);

  final SayAndGuessLogic contactLogic =
      Get.put(SayAndGuessLogic(), permanent: false);
  final SayAndGuessState state = Get.find<SayAndGuessLogic>().state;
  final userManager = Get.find<UserManager>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xffffffff),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Image.asset(
                  height: 149.w,
                  fit: BoxFit.fill,
                  assetPath("act_page_bottom_bg.webp"))),
          Column(
            children: [
              _buildToolBar(context),
              _createMessageContent(context),
            ],
          ),
          Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  _buildInputArea(context),
                  Obx(() => Container(
                        child: state.showEmojiPicker.value
                            ? _buildEmojiPicker()
                            : null,
                      )),
                ],
              )),
          Obx(() {
            return state.showAudioRecord.value
                ? AudioRecordWidget(
                    logic: contactLogic.audioRecordLogic,
                  )
                : const SizedBox();
          }),
        ],
      ),
    );
  }

  Widget _buildToolBar(BuildContext context) {
    return Obx(() => Container(
          height: 307.w,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Positioned(
                  left: 0,
                  top: 0,
                  right: 0,
                  bottom: 33.w,
                  child: Image.asset(
                      fit: BoxFit.fill, assetPath("act_page_top_bg.webp"))),
              Positioned(
                top: 3.w + state.statusBarHeight.value,
                left: 10.w,
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    padding: EdgeInsets.all(6.w),
                    color: Colors.transparent,
                    alignment: Alignment.centerLeft,
                    child: Image(
                        width: 26.w,
                        height: 26.w,
                        fit: BoxFit.fill,
                        image:
                            const AssetImage('assets/images/appbar_back.png')),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  margin:
                      EdgeInsets.only(top: 9.w + state.statusBarHeight.value),
                  child: Stack(
                    alignment: Alignment.topRight,
                    children: [
                      GestureDetector(
                        behavior: HitTestBehavior.deferToChild,
                        onTap: () {
                          contactLogic.showRuleDialog();
                        },
                        child: Image.asset(
                            fit: BoxFit.fill,
                            height: 67.w,
                            width: 187.w,
                            assetPath("say_and_guess_page_title_icon.webp")),
                      ),
                    ],
                  ),
                ),
              ),
              Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    margin: EdgeInsets.only(
                      bottom: 50.w,
                    ),
                    width: 231.w,
                    height: 154.w,
                    padding: EdgeInsets.only(
                        left: 30.w, right: 43.w, top: 43.w, bottom: 22.w),
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.fill,
                            image: AssetImage(assetPath(
                                "say_and_guess_page_top_icon.webp")))),
                    child: state.isActor.value
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(7.w),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                if (state.videoPlayerController.value != null)
                                  VlcPlayer(
                                    key: ValueKey(
                                        state.videoPlayerController.value),
                                    controller:
                                        state.videoPlayerController.value!,
                                    aspectRatio: 16 / 9,
                                    placeholder: CachedNetworkImage(
                                      imageUrl: state.videoCoverImg.value,
                                      errorWidget: (context, url, error) {
                                        return Container(
                                          color: Colors.grey,
                                        );
                                      },
                                    ),
                                  ),
                                if (!state.videoIsPlay.value)
                                  GestureDetector(
                                    onTap: () async {
                                      contactLogic.playVideo();
                                    },
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        Container(
                                          color: const Color(0x33000000),
                                        ),
                                        Image.asset(
                                            width: 75.w,
                                            height: 75.w,
                                            assetPath(
                                                "say_and_guess_play_icon.webp"))
                                      ],
                                    ),
                                  )
                              ],
                            ),
                          )
                        : GestureDetector(
                            onTap: () {
                              contactLogic.playMyVoice();
                            },
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                LottieBuilder.asset(
                                    repeat: true,
                                    fit: BoxFit.fill,
                                    controller: contactLogic.controller,
                                    "assets/lottie/sanAndGuessPlay/data.json"),
                                LottieBuilder.asset(
                                    repeat: true,
                                    fit: BoxFit.fill,
                                    width: 50.w,
                                    height: 50.w,
                                    controller: contactLogic.controller,
                                    "assets/lottie/sanAndGuessPlayCircle/data.json")
                              ],
                            ),
                          ),
                  )),

              ///按钮，表演者是播放自己声音的按钮，答题者是答题按钮
              Align(
                alignment: Alignment.bottomCenter,
                child: Obx(() => state.isActor.value
                    ? GestureDetector(
                        onTap: () {
                          contactLogic.playMyVoice();
                        },
                        child: Container(
                          margin: EdgeInsets.only(bottom: 16.w),
                          width: 78.w,
                          alignment: Alignment.center,
                          height: 38.w,
                          child: LottieBuilder.asset(
                              width: 78.w,
                              animate: false,
                              repeat: true,
                              height: 38.w,
                              alignment: Alignment.center,
                              fit: BoxFit.fill,
                              controller: contactLogic.controller,
                              "assets/lottie/sanAndGuessPlayRect/data.json"),
                        ),
                      )
                    : GestureDetector(
                        onTap: () {
                          contactLogic.showAnswerDialog();
                        },
                        child: Container(
                          width: 210.w,
                          alignment: Alignment.center,
                          height: 44.w,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  fit: BoxFit.fill,
                                  image: AssetImage(assetPath(
                                      "act_and_guess_answer_button_bg.webp")))),
                          child: Text(
                            "填写答案 ${(2 - state.remainCount.value)}/2",
                            style: TextStyle(
                                fontSize: 14.w,
                                color: ColorUtil.color_54342F,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      )),
              ),

              ///对方的答题状态
              Positioned(
                left: 16.w,
                bottom: 78.w,
                child: Container(
                  width: 48.w,
                  height: 27.w,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage(
                            assetPath(globalStoreData.otherIsOnLine.value
                                ? "act_page_status_online_bg.webp"
                                : "act_page_status_offline_bg.webp"),
                          ))),
                  padding: EdgeInsets.only(top: 3.w),
                  alignment: Alignment.center,
                  child: Text(
                    state.isActor.value ? "答题" : "出题",
                    style: TextStyle(
                        fontSize: 14.w,
                        color: globalStoreData.otherIsOnLine.value
                            ? Colors.white
                            : ColorUtil.color_7C565B),
                  ),
                ),
              ),

              ///对方的头像
              Positioned(
                left: 8.w,
                bottom: 110.w,
                child: Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: 15.w,left: 15.w,right: 15.w),
                      width: 35.w,
                      height: 35.w,
                      alignment: Alignment.center,
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              fit: BoxFit.fill,
                              image:
                                  AssetImage(assetPath("home_head_bg.png")))),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(5.w),
                        child: CachedNetworkImage(
                          imageUrl:
                              userManager.rxUser.value?.other_user?.head ?? "",
                          fit: BoxFit.fill,
                          errorWidget: (context, error, stackTrace) {
                            return Image.asset(
                                fit: BoxFit.fill,
                                width: 35.w,
                                height: 35.w,
                                userManager.rxUser.value?.otherDefaultHead() ??
                                    assetPath("default_head_1.webp"));
                          },
                        ),
                      ),
                    ),
                    if (globalStoreData.mProperty.value?.isOtherVip() == true )
                      Positioned(
                          top: 0.w,
                          left: 7.w,
                          child: Image.asset(
                              width: 25.w,
                              height: 25.w,
                              fit: BoxFit.fill,
                              assetPath("vip_indicator.webp"))),
                    ///对方在线状态
                    Positioned(
                        right: 15.w,
                        top: 12.w,
                        child: Container(
                          width: 9.w,
                          height: 9.w,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border:
                                  Border.all(width: 1.w, color: Colors.white),
                              color: globalStoreData.otherIsOnSayAndGuess.value
                                  ? const Color(0xFFA2D960)
                                  : const Color(0xFFE6E6E6)),
                        ))
                  ],
                ),
              ),

              ///我的的答题状态
              Positioned(
                right: 16.w,
                bottom: 78.w,
                child: Container(
                  width: 48.w,
                  height: 27.w,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: AssetImage(
                            assetPath("act_page_status_online_bg.webp"),
                          ))),
                  padding: EdgeInsets.only(top: 3.w),
                  alignment: Alignment.center,
                  child: Text(
                    state.isActor.value ? "出题" : "答题",
                    style: TextStyle(fontSize: 14.w, color: Colors.white),
                  ),
                ),
              ),

              ///我的的头像
              Positioned(
                right: 8.w,
                bottom: 110.w,
                child: Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: 15.w, left: 15.w, right: 15.w),
                      width: 35.w,
                      height: 35.w,
                      alignment: Alignment.center,
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              fit: BoxFit.fill,
                              image:
                                  AssetImage(assetPath("home_head_bg.png")))),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(5.w),
                        child: CachedNetworkImage(
                          imageUrl: userManager.rxUser.value?.head ?? "",
                          width: 34.w,
                          height: 34.w,
                          fit: BoxFit.fill,
                          errorWidget: (context, error, stackTrace) {
                            return Image.asset(
                                fit: BoxFit.fill,
                                width: 32.w,
                                height: 32.w,
                                userManager.rxUser.value?.defaultHead() ??
                                    assetPath("default_head_1.webp"));
                          },
                        ),
                      ),
                    ),
                    if (globalStoreData.mProperty.value?.isVip() == true)
                      Positioned(
                          top: 0.w,
                          left: 7.w,
                          child: Image.asset(
                              width: 25.w,
                              height: 25.w,
                              fit: BoxFit.fill,
                              assetPath("vip_indicator.webp"))),
                    ///在线状态
                    Positioned(
                        right: 15.w,
                        top: 12.w,
                        child: Container(
                          width: 9.w,
                          height: 9.w,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border:
                                  Border.all(width: 1.w, color: Colors.white),
                              color: const Color(0xFFA2D960)),
                        ))
                  ],
                ),
              ),
            ],
          ),
        ));
  }

//  输入内容部分
  Widget _buildInputArea(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          left: 18.w,
          top: 16.w,
          right: 18.w,
          bottom: 20.w + MediaQuery.of(context).viewInsets.bottom),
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
      child: Row(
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
                              hintStyle: TextStyle(color: Color(0xFFC4ACAD)),
                              border: OutlineInputBorder(),
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              isCollapsed: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 4),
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
                            final cancel = detail.localPosition.dy < -100;
                            if (cancel !=
                                contactLogic
                                    .audioRecordLogic.cancelAction.value) {
                              contactLogic.audioRecordLogic.cancelAction.value =
                                  cancel;
                              if (await Vibration.hasVibrator() == true) {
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
                                borderRadius: BorderRadius.circular(16)),
                            child: const Text(
                              "按住说话",
                              style: TextStyle(
                                  fontSize: 14, color: Color(0xFF6C6058)),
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
    final entity = await CameraPicker.pickFromCamera(ctx);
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

  Widget _createMessageContent(BuildContext context) {
    return Expanded(
        child: GestureDetector(
      onTap: () => contactLogic.hideKeyboard(),
      child: Container(
        color: Colors.transparent,
        child: Obx(
          () => state.messages.isNotEmpty
              ? Container(
                  alignment: Alignment.topCenter,
                  child: ListView.builder(
                      shrinkWrap: true,
                      reverse: true,
                      padding: EdgeInsets.only(top: 10.w, bottom: 100.w),
                      controller: contactLogic.scrollController,
                      itemCount: state.messages.length,
                      itemBuilder: (context, index) {
                        return _createMessage(index);
                      }),
                )
              : ((state.isLoaded.value)
                  ? _buildEmptyState()
                  : const SizedBox()),
        ),
      ),
    ));
  }

  _buildEmptyState() {
    return SizedBox();
  }

  Widget? _createMessage(int index) {
    final message = state.messages[index];
    final lastMessage =
        index < (state.messages.length - 1) ? state.messages[index + 1] : null;
    return ChatFactory.createActMessageWidget(message,
        voiceControl: contactLogic, lastMessage: lastMessage);
  }
}
