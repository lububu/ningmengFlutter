import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mika/bean/point.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/main.dart';
import 'package:mika/message/message_manager.dart';
import 'package:mika/user/user_center.dart';
import 'package:mika/utils/Analytics.dart';
import 'package:mika/view/main/bean/store_data.dart';
import 'package:mika/view/main/roleWidget/image_role.dart';
import 'package:mika/view/main/room.dart';
import 'package:mika/view/utils/dash_decoration.dart';
import 'package:screenshot/screenshot.dart';

import '../../constant/ColorUtil.dart';
import '../../dialog/public_dialog.dart';
import '../../utils/utils.dart';
import 'main/logic.dart';
import 'main/state.dart';

// UI 实现
class SceneView extends StatelessWidget {
  final MainPageLogic controller = Get.find<MainPageLogic>();
  final MainPageState state = Get.find<MainPageLogic>().state;

  SceneView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Obx(() {
        return Stack(
          key: controller.listKey,
          children: [
            if (state.inEdit.value)
              Positioned(
                bottom: 0,
                child: Container(
                  color: const Color(0xFFC3CE96),
                  height: 110.w,
                  width: 375.w,
                ),
              ),
            AnimatedScale(
              scale: controller.state.showInteraction.value ? 1.3 : 1,
              duration: const Duration(milliseconds: 500),
              child: ListView.builder(
                reverse: true,
                padding: EdgeInsets.only(
                    bottom: state.inEdit.value ? 110.w : 10.w, top: 0),
                itemCount:
                    globalStoreData.mUserInfoState.mDecorationData.length + 1,
                controller: controller.scrollController,
                // 添加 physics 属性来限制滑动边界
                physics: const ClampingScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  if (index ==
                      (globalStoreData.mUserInfoState.mDecorationData.length)) {
                    return const LockRoom();
                  } else {
                    final room = globalStoreData.mUserInfoState.mDecorationData
                        .elementAt(index);
                    return RoomWidget(
                      index,
                      key: controller.getRoomKey(room.id.toString()),
                    );
                  }
                },
                // children: buildRealRoom(),
              ),
            ),
            _buildEditGroup(),
            if (state.showUnlockRoomAnimation.value)
              Container(
                color: Colors.transparent,
              )
          ],
        );
      }),
    );
  }

  //根据controller中state的inEditFurniture数据
  _buildEditGroup() {
    if (controller.state.inEditFurniture.value != null) {
      if (!(controller.state.inEditFurniture.value?.justReplace() ?? false)) {
        return _buildNormalEdit();
      }
    }
    return const SizedBox();
  }
  bool inDrag = false;
  Stack _buildNormalEdit() {
    return Stack(
      children: [
        GestureDetector(
          onTap: () {
            if (inDrag) {
              return;
            }
            controller.exitRoleClick();
          },
          child: Container(
            color: Colors.transparent,
          ),
        ),
        Positioned(
            left: (controller.state.editGlobalPosition.value?.x ?? 0) - 14,
            top: (controller.state.editGlobalPosition.value?.y ?? 0) - 14,
            child: Builder(
              builder: (context) => Draggable(
                  //拖拽处理
                  child: _buildEditRole(),
                  onDragEnd: (details) {
                    //获取context
                    inDrag =false;
                    controller.onDragEnd(details);
                  },
                  onDragStarted: () {
                    inDrag =true;
                    controller.editPosition = PointDouble(0.0, 0.0);
                  },
                  onDragUpdate: (details) {
                    controller.onDrag(context, details);
                  },
                  childWhenDragging: Container(),
                  feedback: _buildEditRole()),
            ))
      ],
    );
  }

  ///编辑时拖动的widget
  _buildEditRole() {
    return (controller.state.inEditFurniture.value == null)
        ? SizedBox()
        : Stack(
            children: [
              Container(
                  padding: const EdgeInsets.all(8),
                  child: Obx(() => Container(
                        padding: const EdgeInsets.all(6),
                        decoration: DashDecoration(
                            color: controller.state.canSave.value
                                ? const Color(0x73B2E5BD)
                                : const Color(0x6BFF9090),
                            lineColor: controller.state.canSave.value
                                ? const Color(0xFF9BB77B)
                                : const Color(0xFFFDA1A1),
                            strokeWidth: 1.5,
                            radius: const Radius.circular(16),
                            pointWidth: 6,
                            step: 6,
                            span: 6),
                        child: Container(
                          key: controller.editKey,
                          child: Opacity(
                            opacity:
                                (controller.state.inEditFurniture.value?.type ==
                                        "3")
                                    ? 0.5
                                    : 1,
                            child:
                                (controller.state.inEditFurniture.value != null)
                                    ? buildRole(
                                        controller.state.inEditFurniture.value!,
                                      )
                                    : const SizedBox(),
                          ),
                        ),
                      ))),
              if (controller.state.inEditFurniture.value?.isEditable == true)
                Positioned(
                    left: 0,
                    top: 0,
                    child: GestureDetector(
                      onTap: () => controller.deleteRoleClick(),
                      child:
                          Image.asset(assetPath("furniture_delete_icon.png")),
                    )),
              if (controller.state.inEditFurniture.value?.mirrorChangAble ==
                  true)
                Positioned(
                    right: 0,
                    top: 0,
                    child: GestureDetector(
                      onTap: () => controller.mirrorRoleClick(),
                      child:
                          Image.asset(assetPath("furniture_rotate_icon.png")),
                    ))
            ],
          );
  }
}

///房间
class RoomWidget extends StatefulWidget {
  int index;

  RoomWidget(this.index, {super.key});

  @override
  State<StatefulWidget> createState() => RoomState(index);
}

class RoomState extends State<RoomWidget> {
  int index;
  final MainPageLogic mainPageLogic = Get.find<MainPageLogic>();
  var decorationData = globalStoreData.mUserInfoState.mDecorationData;

  final ScreenshotController screenshotController = ScreenshotController();

  RoomState(this.index);

  @override
  void initState() {
    super.initState();
  }

  ///截图
  Future<Uint8List?> getRoomImage() {
    return screenshotController.capture();
  }

  Room? getRoom() {
    return decorationData.value.elementAtOrNull(index);
  }

  @override
  Widget build(BuildContext context) {
    final room = getRoom();
    return Screenshot(
        controller: screenshotController,
        child: SizedBox(
            width: room?.width.w,
            height: room?.height.w, // 固定高度
            child: Obx(() => Stack(
                  children: buildRoles(),
                ))));
  }

  ///创建房间里的角色
  List<Widget> buildRoles() {
    final room = getRoom();
    if (room == null) {
      return [const SizedBox()];
    }
    final list = <Widget>[];
    final roles = decorationData.elementAt(index).roles;

    final items = roles.map((role) {
      if (role.type == "100") {
        return Container(
            alignment: Alignment.bottomCenter,
            margin: EdgeInsets.only(bottom: 100.w),
            child: _buildRole(role, room));
      }
      return Positioned(
          left: role.x.w, top: role.y.w, child: _buildRole(role, room));
    });
    list.addAll(items);
    if (mainPageLogic.state.inReplaceFurniture.value != null) {
      final replaceEditRole = mainPageLogic.state.inReplaceFurniture.value;
      for (var role in roles) {
        if ((role.justReplace()) && replaceEditRole!.type == role.type) {
          final editItem = Positioned(
              left: role.x.w,
              top: role.y.w,
              child: Container(
                alignment: Alignment.center,
                width: role.width.w,
                height: role.height.w,
                child: GestureDetector(
                  onTap: () {
                    final ro = getRoom();
                    if (ro != null) {
                      mainPageLogic.replaceRole(ro, role, replaceEditRole);
                    }
                  },
                  child: Container(
                      child: Image.asset(
                          width: 40.w,
                          height: 49.w,
                          fit: BoxFit.fill,
                          assetPath((replaceEditRole.id == role.id)
                              ? "furniture_replace_disable.webp"
                              : "furniture_replace_enable.webp"))),
                ),
              ));
          list.add(editItem);
        }
      }
    }

    return list;
  }

  Widget _buildRole(Furniture role, Room room) {
    ///mika不可编辑
    if (mainPageLogic.state.inEdit.value && role.type == "100") {
      return const SizedBox();
    }
    var opacity = 1.0;

    var editRoll = mainPageLogic.state.inEditFurniture.value;
    if (editRoll != null) {
      ///编辑地饰时，需要半透明显示其他物品
      opacity = (!role.justReplace() && editRoll.type == "3") ? 0.5 : 1;
    }
    Widget roleWidget = Builder(builder: (context) {
      return GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          mainPageLogic.onRoleClick(context, role, room);
        },
        child: (mainPageLogic.state.inEditFurniture.value == role)
            ? const SizedBox()
            : buildRole(
                role,
                room: room,
              ),
      );
    });

    return Stack(
      alignment: Alignment.center,
      children: [
        Opacity(
          opacity: opacity,
          child: roleWidget,
        ),
      ],
    );
  }
}

class LockRoom extends StatefulWidget {
  const LockRoom({super.key});

  @override
  State<StatefulWidget> createState() {
    return LockState();
  }
}

class LockState extends State<LockRoom> with SingleTickerProviderStateMixin {
  UserManager userManager = Get.find<UserManager>();

  final MainPageLogic controller = Get.find<MainPageLogic>();
  final MainPageState state = Get.find<MainPageLogic>().state;
  var canShowLockRoom = true;
  var unlockRoomFishCount = 0;
  StreamSubscription? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = userManager.rxUser.listen(onUserChange);
    // AnimationController(vsync: this,duration: );
    onUserChange(userManager.user);
  }

  void _unLockRoom(BuildContext context) {
    if ((globalStoreData.fishCount.value) < unlockRoomFishCount) {
      MyToastUtil.showFormalToast("你的小鱼干不够呦，快去打工给mika盖房吧");
    } else {
      ssReportSSEEvent("room_page_im",
          parameters: {"room_number_suc": userManager?.user?.mika?.room ?? 1});
      showDialog(
          context: context,
          barrierColor: ColorUtil.color_70A0A0A0,
          barrierDismissible: false,
          builder: (_) {
            return PopScope(
                canPop: false, child: UnlockRoomDialog(unlockRoomFishCount));
          }).then((v) {
        if (v is int) {
          ssReportSSEEvent("resource_change", parameters: {
            "change_reason": "解锁房间",
            "change_name": "小鱼干",
            "change_type": "消耗",
            "change_number": unlockRoomFishCount,
          });
          state.showUnlockRoomAnimation.value = true;
          Future.delayed(const Duration(milliseconds: 2000), () {
            userManager.updateUserinfo();
            state.showUnlockRoomAnimation.value = false;
            MessageManager.syncStatusMessage(
                MessageManager.MESSAGE_USER_INFO_CHANGE);
            //执行动画
            controller.addRoom(v);
          });
        }
      });
    }
  }

  onUserChange(UserBean? user) {
    final showRoom = user?.canShowLockRoom() ?? true;
    if (canShowLockRoom != showRoom) {
      setState(() {
        canShowLockRoom = showRoom;
      });
    }
    var fishCount = 0;
    if (user?.roomIsLock() ?? true) {
      fishCount = 0;
    } else {
      final room = user?.mika?.room ?? 1;
      fishCount =
          globalStoreData.globalConfig.value?.unLockRoomFishList?[room] ?? 1000;
    }
    if (unlockRoomFishCount != fishCount) {
      setState(() {
        unlockRoomFishCount = fishCount;
      });
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return (canShowLockRoom)
        ? SizedBox(
            width: 375.w,
            height: 183.w,
            child: Stack(
              fit: StackFit.expand,
              alignment: Alignment.center,
              children: [
                Image.asset(
                  assetPath("furniture_ground_img.png"),
                  fit: BoxFit.cover,
                ),
                Container(
                  color: const Color(0x33252525),
                ),
                Obx(() => state.showUnlockRoomAnimation.value
                    ? Align(
                        alignment: Alignment.center,
                        child: LottieBuilder.asset(
                          animate: state.showUnlockRoomAnimation.value,
                          "assets/lottie/unlockRoom/data.json",
                          repeat: false,
                        ),
                      )
                    : GestureDetector(
                        onTap: () {
                          if (unlockRoomFishCount > 0) {
                            _unLockRoom(context);
                          }
                        },
                        child: UnconstrainedBox(
                          child: Container(
                            width: 91.w,
                            height: 77.w,
                            alignment: Alignment.topCenter,
                            padding: EdgeInsets.only(top: 17.w),
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                    fit: BoxFit.fill,
                                    image: AssetImage(
                                        assetPath("room_locked_word.png")))),
                            child: Column(
                              spacing: 4,
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  (unlockRoomFishCount == 0)
                                      ? "Mika"
                                      : "$unlockRoomFishCount",
                                  style: const TextStyle(
                                      color: Color(0xFFFEF6E9),
                                      fontSize: 10,
                                      fontFamily: FontFamily.jcytFont,
                                      fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  (unlockRoomFishCount == 0)
                                      ? "下阶段解锁房间"
                                      : "小鱼干解锁房间",
                                  style: const TextStyle(
                                      color: Color(0xFFFEF6E9),
                                      fontSize: 9,
                                      fontFamily: FontFamily.jcytFont,
                                      fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ))
              ],
            ),
          )
        : const SizedBox();
  }
}

Widget buildRole(Furniture role, {Room? room, key}) {
  Widget widget;
  print("buildRole: ${role.toJson().toString()}");
  //0:地板  1：墙壁  4：邮箱 5：木台  2：家具 3：地毯 6：墙饰 100:mika
  switch (role.type) {
    case "0":
    case "1":
      widget = FloorRoleWidget(role: role, room: room);
      break;
    case "2":
    case "3":
    case "5":
    case "6":
      try {
        widget = ImageRoleWidget(role: role, room: room);
      } catch (e) {
        print(e);
        widget = const SizedBox(width: 0, height: 0);
      }
      break;
    case "4": //邮箱
      widget = MailRoleWidget(role: role, room: room);
      break;
    case "100":
      widget = MikaRoleWidget(key: key, role: role, room: room);
      break;
    default:
      widget = const SizedBox();
  }
  return widget;
}
