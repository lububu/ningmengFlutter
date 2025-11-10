import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/bean/user_bean.dart';
import 'package:mika/core/widget/datetime_picker/date_format.dart';
import 'package:mika/dialog/version/version_update_dialog.dart';

import '../../constant/ColorUtil.dart';
import '../../core/utils/my_toast_util.dart';
import '../../core/widget/appbar/my_appbar.dart';
import '../../utils/utils.dart';
import 'mine_widget/MineHomeItemWidget.dart';
import '../../dialog/information_constellation_bottom.dart';
import '../../dialog/information_date_bottom.dart';
import '../../dialog/information_input_name_dialog.dart';
import '../../dialog/information_sex_bottom.dart';
import '../../user/user_center.dart';
import 'mine_info_logic.dart';
import 'mine_info_state.dart';

/// 个人信息、闺蜜信息
class MineInfoPage extends StatelessWidget {
  MineInfoPage({Key? key}) : super(key: key);

  final MineInfoLogic logic = Get.put(MineInfoLogic());
  final MineInfoState state = Get.find<MineInfoLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.topCenter,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/gird_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Stack(
          children: [
            ListView(
              children: [
                Container(
                  alignment: Alignment.topCenter,
                  margin: const EdgeInsets.only(top: 40),
                  height: 8.w,
                ),
                Container(
                  width: 348.w,
                  margin: const EdgeInsets.only(left: 10, right: 18, top: 34),
                  padding: const EdgeInsets.only(left: 22, right: 22),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/info_bg.webp'),
                      fit: BoxFit.fill, // 完全填充
                    ),
                  ),
                  child: Obx(() => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 70.w,
                            height: 70.w,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    'assets/images/home_head_bg1.webp'),
                                fit: BoxFit.fill,
                              ),
                            ),
                            padding: const EdgeInsets.all(2),
                            margin: const EdgeInsets.only(left: 12, top: 60),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(14.w),
                              child: Image.network(
                                state.head.value,
                                width: 90.w,
                                height: 90.w,
                                fit: BoxFit.cover,
                                errorBuilder: (ctx, error, ss) {
                                  return Image.asset(
                                    state.infoType.value == 0
                                        ? logic.userCenter.user
                                                ?.defaultHead() ??
                                            assetPath("default_head_1.webp")
                                        : logic.userCenter.user
                                                ?.otherDefaultHead() ??
                                            assetPath("default_head_2.webp"),
                                    width: 90.w,
                                    height: 90.w,
                                    fit: BoxFit.cover,
                                  );
                                },
                              ),
                            ),
                          ),
                          GestureDetector(
                            child: MineInfoWidget(
                              iconImgPath: 'assets/images/information_name.webp',
                              titleStr: '昵称',
                              valueStr: state.name.value,
                              arrowImgPath: state.infoType.value == 0
                                  ? 'assets/images/mine_home_item_arrow_right_img.webp'
                                  : '',
                              isBottomLine: true,
                            ),
                            onTap: () {
                              if (state.infoType.value == 0) {
                                showDialog(
                                    context: Get.context!,
                                    barrierDismissible: true,
                                    builder: (_) {
                                      return Scaffold(
                                        backgroundColor: Colors.transparent,
                                        body: Center(
                                          child: SingleChildScrollView(
                                            child: InformationInputNameDialog(
                                              defaultName: state.name.value,
                                              onConfirm: (value) {
                                                state.name.value = value;
                                                logic.upInformation();
                                              },
                                            ),
                                          ),
                                        ),
                                      );
                                    });
                              }
                            },
                          ),
                          GestureDetector(
                            child: MineInfoWidget(
                              iconImgPath: 'assets/images/information_sex.webp',
                              titleStr: '性别',
                              valueStr: state.sex.value,
                              arrowImgPath: state.infoType.value == 0
                                  ? 'assets/images/mine_home_item_arrow_right_img.webp'
                                  : '',
                              isBottomLine: true,
                            ),
                            onTap: () {
                              if (state.infoType.value == 0) {
                                Get.bottomSheet(
                                  InformationSexBottom(
                                    defaultSex: state.sex.value,
                                    onCancel: () {},
                                    onConfirm: (value) {
                                      state.sex.value = value;
                                      logic.upInformation();
                                      Get.back();
                                    },
                                  ),
                                );
                              }
                            },
                          ),
                          GestureDetector(
                            child: MineInfoWidget(
                              iconImgPath:
                                  'assets/images/information_birthday.webp',
                              titleStr: '生日',
                              valueStr: state.birthday.value,
                              arrowImgPath: state.infoType.value == 0
                                  ? 'assets/images/mine_home_item_arrow_right_img.webp'
                                  : '',
                              isBottomLine: true,
                            ),
                            onTap: () {
                              if (state.infoType.value == 0) {
                                Get.bottomSheet(InformationDateBottom(
                                  defaultSelectYear: state.birthday.value ==
                                          "未知"
                                      ? '2008'
                                      : state.birthday.value.substring(0, 4),
                                  defaultSelectMonth: state.birthday.value ==
                                          "未知"
                                      ? '01'
                                      : state.birthday.value.substring(5, 7),
                                  defaultSelectDay: state.birthday.value == "未知"
                                      ? '01'
                                      : state.birthday.value.substring(8, 10),
                                  onCancel: () {},
                                  onConfirm: (value) {
                                    state.birthday.value = value;
                                    logic.setConstellation();
                                    logic.upInformation();
                                  },
                                ));
                              }
                            },
                          ),
                          GestureDetector(
                            child: MineInfoWidget(
                              iconImgPath:
                                  'assets/images/information_constellation.webp',
                              titleStr: '星座',
                              valueStr: state.constellation.value,
                              arrowImgPath: state.infoType.value == 0
                                  ? 'assets/images/mine_home_item_arrow_right_img.webp'
                                  : '',
                              isBottomLine: true,
                            ),
                            onTap: () {
                              if (state.infoType.value == 0) {
                                Get.bottomSheet(InformationConstellationBottom(
                                  defaultConstellation:
                                      state.constellation.value.isEmpty
                                          ? '水瓶座'
                                          : state.constellation.value,
                                  onCancel: () {},
                                  onConfirm: (value) {
                                    state.constellation.value = value;
                                    logic.upInformation();
                                  },
                                ));
                              }
                            },
                          ),
                          _buildID(),
                          GestureDetector(
                            child: MineInfoWidget(
                              iconImgPath:
                                  'assets/images/information_loginType.webp',
                              titleStr: '登录方式',
                              valueStr: state.loginTypeStr.value,
                              arrowImgPath: '',
                              isBottomLine: true,
                            ),
                            onTap: () {},
                          ),
                          GestureDetector(
                            child: MineInfoWidget(
                              iconImgPath:
                                  'assets/images/information_version.webp',
                              titleStr: '版本号',
                              valueStr: '${state.versionName.value}    ',
                              arrowImgPath: state.infoType.value == 0
                                  ? state.versionNewCode.value >
                                          state.versionCode.value
                                      ? 'assets/images/info_img.webp'
                                      : ''
                                  : '',
                              isBottomLine: false,
                            ),
                            onTap: () {
                              if (state.versionNewCode.value >
                                  state.versionCode.value) {
                                showVersionUpdateDialog(state.isforce.value,
                                    "Mika更新强势来袭！", state.upContent.value);
                              }
                            },
                          ),
                        ],
                      )),
                ),
              ],
            ),
            MyAppBar(
              context,
              false,
              title: state.infoType.value == 0 ? '个人信息' : '闺蜜信息',
              rightType: 2,
              paddingTop: MediaQuery.of(context).padding.top,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildID() {
    return GestureDetector(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 24, bottom: 24),
            margin: const EdgeInsets.only(left: 12),
            color: Colors.transparent,
            child: Row(
              spacing: 8.w,
              children: [
                // 使用传入的 iconImgPath 来加载图片
                Image.asset(
                  'assets/images/information_id.webp',
                  width: 24.w,
                  height: 24.w,
                ),
                // 使用传入的 titleStr 显示标题
                Text(
                  'ID',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: ColorUtil.color_845D5B,
                  ),
                ),

                Expanded(child: Container()), // 占位

                // 使用传入的 arrowImgPath 来加载箭头图片
                Row(
                  children: [
                    Image.asset(
                      'assets/images/info_copy.webp',
                      width: 16.w,
                      height: 16.w,
                    ),
                    SizedBox(
                      width: 4.w,
                    ),
                    Text(
                      state.code.value,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: ColorUtil.color_675A52,
                      ),
                    ),
                    SizedBox(
                      width: 6.w,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Image.asset(
            'assets/images/my_h.webp',
            width: 285.w,
            height: 1.w,
            fit: BoxFit.fill,
          )
        ],
      ),
      onTap: () {
        Clipboard.setData(ClipboardData(text: state.code.value));
        MyToastUtil.showFormalToast('复制成功~');
      },
    );
  }
}
