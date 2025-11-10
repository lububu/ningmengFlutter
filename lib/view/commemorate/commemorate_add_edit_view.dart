import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:mika/constant/ColorUtil.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/appbar/my_appbar.dart';
import 'package:mika/dialog/information_date_bottom.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/view/commemorate/commemorate_widget/CommemorateItemWidget.dart';
import 'package:mika/utils/text_input_limit.dart';
import 'package:mika/view/commemorate/commemorate_add_edit_logic.dart';
import 'package:mika/view/commemorate/commemorate_add_edit_state.dart';
import 'package:shake_animation_widget/shake_animation_widget.dart';

///纪念日 添加或者编辑
class CommemorateAddEditPage extends StatelessWidget {
  final CommemorateAddEditLogic logic = Get.put(CommemorateAddEditLogic());
  final CommemorateAddEditState state =
      Get.find<CommemorateAddEditLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // color: const Color(0xffF9F7F5),
        decoration: const BoxDecoration(
          color: ColorUtil.color_fefcfd,
          image: DecorationImage(
            image: AssetImage('assets/images/gird_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        width: double.infinity,
        child: Stack(
          children: [
            // 新增的顶部装饰图片
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: GestureDetector(
                onTap: () {
                  state.isFocusNode.value = false;
                  state.commentFocusNode.unfocus();
                },
                child: Image.asset(
                  'assets/images/commemorate_bg_img.png',
                  fit: BoxFit.fitWidth,
                ),
              ),
            ),
            Column(
              children: [
                Obx(
                  () => MyAppBar(
                    context,
                    false,
                    title: (state.saveData.value.id == null)
                        ? '添加纪念日'
                        : (state.saveData.value.type == 1)
                            ? '编辑领证日期'
                            : '编辑纪念日',
                    rightType: 2,
                    paddingTop: MediaQuery.of(context).padding.top,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 30),
                  width: state.saveData.value.isWide ? 340.w : 170.w,
                  height: 170.h,
                  child: Obx(
                    () => GestureDetector(
                      onTap: () {
                        state.isFocusNode.value = false;
                        state.commentFocusNode.unfocus();
                      },
                      child: CommemorateItemWidget(
                        style: state.saveData.value.type == 1
                            ? 0
                            : state.saveData.value.style ?? 0,
                        bgImgPath: state.saveData.value.imgPathStr,
                        titleStr: (state.saveData.value.name?.isEmpty ?? true)
                            ? '请输入1-8个字'
                            : (state.saveData.value.name ?? ''),
                        startRichStr:
                            state.saveData.value.getModelDate().startStr,
                        centerRichStr:
                            state.saveData.value.getModelDate().centerStr == ''
                                ? '今'
                                : state.saveData.value.getModelDate().centerStr,
                        endRichStr: '天',
                        timeStr: state.saveData.value.getDateStr(),
                      ),
                    ),
                  ),
                ),
                _buildShakeAnimationConstellationWidget(context),
                _buildDateAnimationConstellationWidget(context),
                Obx(
                  () => Visibility(
                    visible: state.saveData.value.type == 0,
                    child: Container(
                      margin: EdgeInsets.only(top: 12.h),
                      height: 48.h,
                      child: CommemorateAddEditSelectItemWidget(
                        iconImgPath:
                            'assets/images/commemorate_item_repeat_img.png',
                        titleStr: '每年重复',
                        desStr: '',
                        arrowImgPath: (state.saveData.value.is_repeat ?? false)
                            ? 'assets/images/commemorate_item_repeat_y_img.png'
                            : 'assets/images/commemorate_item_repeat_n_img.png',
                        onRightClick: () {
                          //每年重复的点击
                          state.saveData.value.is_repeat =
                              !(state.saveData.value.is_repeat ?? false);
                          state.saveData.refresh();
                        },
                      ),
                    ),
                  ),
                ),
                Expanded(child: Container()),
                Obx(
                  () => GestureDetector(
                    child: Container(
                      width: 300.w,
                      height: 54.h,
                      margin: const EdgeInsets.only(top: 60, bottom: 20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28.h),
                        image: DecorationImage(
                            image: AssetImage(state.isEdit
                                ? 'assets/images/commemorate_btn_y.png'
                                : 'assets/images/commemorate_btn_n.png'),
                            fit: BoxFit.fill),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '保存',
                        style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            color: state.isEdit
                                ? ColorUtil.color_7C565B
                                : ColorUtil.color_7C565B.withAlpha(125)),
                      ),
                    ),
                    onTap: () {
                      if (state.isEdit == false) {
                        if (state.saveData.value.name?.isEmpty ?? true) {
                          state.constellationAnimationController.start();
                          return;
                        }
                        if (state.saveData.value.date?.isEmpty ?? true) {
                          state.dateAnimationController.start();
                          return;
                        }
                        MyToastUtil.showFormalToast("请输入名称哦~");
                        return;
                      }

                      if (state.saveData.value.type == 1) {
                        //再弹个确认弹窗
                        showPublicDizzyDialog(
                            context, '此处时间会同步至闺蜜证领证时间，确认修改吗？', '确认', '取消', () {
                          logic.updateCer();
                        }, () {});
                        return;
                      }
                      //执行保存操作
                      logic.saveCommemorate();
                    },
                  ),
                ),
                Container(
                  height: 40.h,
                )
              ],
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: buildBomInput(),
            )
          ],
        ),
      ),
    );
  }

  /// 输入框
  Widget buildBomInput() {
    return Obx(() => Visibility(
          visible: state.isFocusNode.value,
          child: Container(
            width: double.infinity,
            padding:
                const EdgeInsets.only(top: 16, bottom: 16, left: 20, right: 20),
            color: Colors.white,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: ColorUtil.color_F7F7F7,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                      controller: state.commentController,
                      focusNode: state.commentFocusNode,
                      keyboardType: TextInputType.multiline,
                      maxLines: 1,
                      minLines: 1,
                      textInputAction: TextInputAction.done,
                      cursorColor: ColorUtil.color_FFD86B,
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: ColorUtil.color_54342F,
                          fontWeight: FontWeight.w500),
                      scrollPadding: EdgeInsets.zero,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        isDense: true,
                      ),
                      inputFormatters: [LengthFormatter(8)],
                      onSubmitted: (value) {
                        if (state.commentController.text.isEmpty) {
                          state.isFocusNode.value = false;
                          state.commentFocusNode.unfocus();
                          return;
                        }
                        logic.sendComment();
                      },
                      onChanged: (value) {
                        // if (value.isNotEmpty) {
                        //   if (value.characters.length == 8) {
                        //     MyToastUtil.showFormalToast("最多8字哦~");
                        //   }
                        // }
                        state.hasInput.value = value.trim().isNotEmpty;
                      },
                    ),
                  ),
                ),
                SizedBox(
                  width: 14.w,
                ),
                GestureDetector(
                  child: Container(
                    width: 70.w,
                    height: 36.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(state.hasInput.value == false
                            ? 'assets/images/mine_feedback_send_btn_not_img.png'
                            : 'assets/images/mine_feedback_send_btn_yes_img.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                    // child: Text(
                    //   '确认',
                    //   style: TextStyle(fontSize: 16.sp, color: Colors.white),
                    // ),
                  ),
                  onTap: () {
                    logic.sendComment();
                  },
                )
              ],
            ),
          ),
        ));
  }

  ShakeAnimationWidget _buildDateAnimationConstellationWidget(
      BuildContext context) {
    return ShakeAnimationWidget(
      ///抖动控制器
      shakeAnimationController: state.dateAnimationController,

      ///微旋转的抖动
      shakeAnimationType: ShakeAnimationType.LeftRightShake,

      ///设置不开启抖动
      isForward: false,

      ///默认为 0 无限执行
      shakeCount: 1,

      ///抖动的幅度 取值范围为[0,1]
      shakeRange: 0.2,

      ///执行抖动动画的子Widget
      child: Container(
        margin: EdgeInsets.only(top: 12.h),
        height: 48.h,
        child: GestureDetector(
          child: Obx(
            () => CommemorateAddEditSelectItemWidget(
              iconImgPath: 'assets/images/commemorate_item_date_img.png',
              titleStr: '时间',
              desStr: (state.saveData.value.date?.isEmpty ?? true)
                  ? Jiffy.now().format(pattern: 'yyyy/MM/dd')
                  : Jiffy.parse((state.saveData.value.date ?? ''))
                      .format(pattern: 'yyyy/MM/dd'),
              arrowImgPath: 'assets/images/commemorate_item_arrow_img.png',
              isEdit: state.saveData.value.date?.isEmpty == false,
            ),
          ),
          onTap: () {
            Get.bottomSheet(
              enableDrag: false,
              PopScope(
                canPop: false,
                child: InformationDateBottom(
                  isFuture: true,
                  defaultSelectYear:
                      (state.saveData.value.date?.isEmpty ?? true)
                          ? Jiffy.now()
                              .format(pattern: 'yyyy/MM/dd')
                              .substring(0, 4)
                          : (state.saveData.value.date ?? '').substring(0, 4),
                  defaultSelectMonth:
                      (state.saveData.value.date?.isEmpty ?? true)
                          ? Jiffy.now()
                              .format(pattern: 'yyyy/MM/dd')
                              .substring(5, 7)
                          : (state.saveData.value.date ?? '').substring(5, 7),
                  defaultSelectDay: (state.saveData.value.date?.isEmpty ?? true)
                      ? Jiffy.now()
                          .format(pattern: 'yyyy/MM/dd')
                          .substring(8, 10)
                      : (state.saveData.value.date ?? '').substring(8, 10),
                  onCancel: () {},
                  onConfirm: (value) {
                    state.saveData.value.date = value;
                    state.saveData.refresh();
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// 抖动名称
  ShakeAnimationWidget _buildShakeAnimationConstellationWidget(
      BuildContext context) {
    return ShakeAnimationWidget(
      ///抖动控制器
      shakeAnimationController: state.constellationAnimationController,

      ///微旋转的抖动
      shakeAnimationType: ShakeAnimationType.LeftRightShake,

      ///设置不开启抖动
      isForward: false,

      ///默认为 0 无限执行
      shakeCount: 1,

      ///抖动的幅度 取值范围为[0,1]
      shakeRange: 0.2,

      ///执行抖动动画的子Widget
      child: Obx(
        () => Visibility(
          visible: state.saveData.value.type == 0,
          child: Container(
            margin: EdgeInsets.only(top: 30.h),
            height: 48.h,
            child: GestureDetector(
              child: CommemorateAddEditSelectItemWidget(
                iconImgPath: 'assets/images/commemorate_item_name_img.png',
                titleStr: '纪念日名称',
                desStr: (state.saveData.value.name?.isEmpty ?? true)
                    ? '请输入1-8个字'
                    : (state.saveData.value.name ?? ''),
                arrowImgPath: 'assets/images/commemorate_item_arrow_img.png',
                isEdit: state.saveData.value.name?.isEmpty == false,
              ),
              onTap: () {
                logic.commentFocusNode();
              },
            ),
          ),
        ),
      ),
    );
  }
}

///纪念日 添加和编辑的下面item 视图
class CommemorateAddEditSelectItemWidget extends StatelessWidget {
  // 构造函数接受传入的参数
  final String iconImgPath;
  final String titleStr;
  final String desStr;
  final String arrowImgPath;
  bool? isEdit = false;

  /// 右边事件
  Function? onRightClick;

  CommemorateAddEditSelectItemWidget({
    Key? key,
    required this.iconImgPath,
    required this.titleStr,
    required this.desStr,
    required this.arrowImgPath,
    this.onRightClick,
    this.isEdit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 0, 16, 0), // 内边距
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 0), // 外边距
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(
          image: AssetImage('assets/images/dariy_add_title_bg_img.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Row(
        spacing: 5.w,
        children: [
          // 使用传入的 iconImgPath 来加载图片
          Image.asset(
            iconImgPath,
            width: 24.w,
            height: 24.h,
            fit: BoxFit.contain,
          ),
          // 使用传入的 titleStr 显示标题
          Text(
            titleStr,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xff54342F),
            ),
          ),

          Expanded(child: Container()), // 占位

          // 使用传入的 desStr 显示描述内容
          Text(
            desStr,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: (isEdit ?? false)
                  ? const Color(0xff54342F)
                  : const Color(0xff908585),
            ),
          ),
          // 使用传入的 arrowImgPath 来加载箭头图片
          GestureDetector(
            child: Image.asset(
              arrowImgPath,
              width: titleStr == '每年重复' ? 48.w : 9.w,
              height: titleStr == '每年重复' ? 24.w : 9.h,
              fit: BoxFit.contain,
            ),
            onTap: () {
              onRightClick!();
            },
          )
        ],
      ),
    );
  }
}
