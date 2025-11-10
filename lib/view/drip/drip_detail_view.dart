import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/core/widget/datetime_picker/date_format.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:path/path.dart';

import '../../bean/album_detail_bean.dart';
import '../../constant/ColorUtil.dart';
import 'drip_detail_logic.dart';
import 'drip_detail_state.dart';

class DripDetailPage extends StatelessWidget {
  DripDetailPage({super.key});

  final DripDetailLogic logic = Get.put(DripDetailLogic());
  final DripDetailState state = Get.find<DripDetailLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: ColorUtil.color_F9F7F5,
          image: DecorationImage(
            image: AssetImage('assets/images/gird_bg.webp'),
            fit: BoxFit.fill,
          ),
        ),
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.only(top: state.statusBarHeight.value),
              child: Column(
                children: [
                  SizedBox(
                    height: 40,
                    child: _topWidget(context),
                  ),
                  Expanded(child: _photoListWidget()),
                ],
              ),
            ),
            Positioned(
              left: 0,
              bottom: 44.h,
              right: 0,
              child: _bottomWidget(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topWidget(BuildContext context) {
    return Obx(
      () =>
          state.isDelete.value ? _topDeleteWidget(context) : _topNormalWidget(),
    );
  }

  Widget _topNormalWidget() {
    return Padding(
      padding: EdgeInsets.only(left: 10.w, right: 16.w),
      child: SizedBox(
        height: 32.h,
        child: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: logic.onBackClick,
                  child: Container(
                    padding: const EdgeInsets.only(left: 6, top: 6, bottom: 6 ,right: 70),
                    color: Colors.transparent,
                    child: Image.asset('assets/images/appbar_back.png'),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: Obx(
                  () => Text(
                    state.titleName.value,
                    style: TextStyle(
                      color: ColorUtil.color_7C565B,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Obx(
                  () => state.photoList.isNotEmpty
                      ? GestureDetector(
                          onTap: logic.onDeleteClick,
                          child: Image.asset(
                              'assets/images/drip_detail_delete_btn.png'),
                        )
                      : const SizedBox(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topDeleteWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: logic.onCancelClick,
              child: Container(
                width: 85.w,
                height: 34.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                        'assets/images/drip_details_cancel_btn_bg.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Center(
                  child: Text(
                    '取消',
                    style: TextStyle(
                      color: ColorUtil.color_7D565B,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Obx(
              () => Text(
                state.titleName.value,
                style: TextStyle(
                  color: ColorUtil.color_54342F,
                  fontSize: 16.sp,
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Obx(
              () => GestureDetector(
                onTap: () {
                  if (state.deleteList.isEmpty) {
                    MyToastUtil.showFormalToast("先选中照片呦");
                    return;
                  }
                  //再弹个确认弹窗
                  showPublicDizzyDialog(
                      context, '删除的照片将无法恢复哦，确认删除吗？', '确认删除', '取消', () {
                    logic.onConfirmClick();
                  }, () {});
                },
                child: Container(
                  width: 85.w,
                  height: 34.h,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(state.deleteList.isEmpty
                          ? 'assets/images/drip_details_cancel_btn_bg.png'
                          : 'assets/images/drip_home_diary_btn_bg.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      state.deleteList.isEmpty
                          ? '删除'
                          : '删除(${state.deleteList.length})',
                      style: TextStyle(
                        color: ColorUtil.color_7D565B,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _photoListWidget() {
    return Obx(
      () => state.photoList.isEmpty
          ? Column(
              children: [
                const Expanded(child: SizedBox()),
                Center(
                  child: Image.asset('assets/images/drip_detail_empty_img.png'),
                ),
                Container(
                  child: Text(
                    '相册空空翻不到mika和你们的美好回忆TVT',
                    style: TextStyle(
                        color: ColorUtil.color_846065,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700),
                  ),
                ),
                SizedBox(height: 160.h),
                const Expanded(child: SizedBox()),
              ],
            )
          : ListView.separated(
              separatorBuilder: (context, index) =>
                  const Divider(height: 20, color: Colors.transparent),
              padding:
                  const EdgeInsets.only(left: 0, right: 0, top: 16, bottom: 16),
              scrollDirection: Axis.vertical,
              itemCount: state.photoList.length,
              itemBuilder: (context, index) {
                return _detailItemWidget(context, index);
              },
            ),
    );
  }

  Widget _detailItemWidget(BuildContext context, int index) {
    final data = state.photoList[index];
    final dateTime = DateFormat('yyyy-MM-dd').parse(data.time);
    final day = DateFormat('dd').format(dateTime);
    final year = DateFormat('yyyy年MM月').format(dateTime);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Container(
          padding: EdgeInsets.only(left: 16.w, right: 16.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    day,
                    style: TextStyle(
                      color: ColorUtil.color_846065,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // 添加下划线装饰
                  Positioned(
                    bottom: 2,
                    child: Container(
                      width: 24.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFAD48B), // 黄色下划线
                        borderRadius: BorderRadius.circular(1.5.h),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 5.w),
              Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: Text(
                  year,
                  style: TextStyle(
                    color: ColorUtil.color_846065,
                    fontSize: 12.sp,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.only(left: 4.w, right: 4.w),
                width: 177.w,
                height: 15.h,
                child: Image.asset(
                  'assets/images/drip_detail_time_bow_img.png',
                  fit: BoxFit.fill,
                ),
              ),
              const Spacer(),
              Obx(
                () => state.isDelete.value
                    ? logic.isAllSelect(index)
                        ? GestureDetector(
                            onTap: () => logic.onAllUnSelectClick(index),
                            child: Text(
                              "取消全选",
                              style: TextStyle(
                                color: ColorUtil.color_846065,
                                fontSize: 12.sp,
                              ),
                            ),
                          )
                        : GestureDetector(
                            onTap: () => logic.onAllSelectClick(index),
                            child: Text(
                              "全选",
                              style: TextStyle(
                                color: ColorUtil.color_846065,
                                fontSize: 12.sp,
                              ),
                            ),
                          )
                    : const SizedBox(),
              )
            ],
          ),
        ),
        SizedBox(height: 6.h),
        Stack(
          alignment: Alignment.centerLeft,
          children: [
            Container(
              padding: EdgeInsets.all(16.w),
              margin: EdgeInsets.only(left: 16.w, right: 16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28.h),
                /*image: const DecorationImage(
                  image: AssetImage('assets/images/drip_detail_day_bg_img.png'),
                  centerSlice: Rect.fromLTRB(50, 25, 150, 75),
                  fit: BoxFit.fill,
                ),*/
              ),
              child: GridView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: 0.8617,
                    crossAxisCount: 3,
                    crossAxisSpacing: 13,
                    mainAxisSpacing: 13),
                itemCount: data.photoList.length,
                itemBuilder: (context, index) {
                  return _photoItemWidget(context, data, index);
                },
              ),
            ),
            //设置一张图片，靠左居中
            Positioned(
              left: -10.w,
              // top: 17.h,
              child: Image.asset(
                'assets/images/drip_detail_book_left_jia.png',
                width: 38.w,
                height: 38.h,
              ),
            )
          ],
        ),
        index == state.photoList.length - 1
            ? SizedBox(height: 100.h)
            : const SizedBox()
      ],
    );
  }

  Widget _photoItemWidget(
    BuildContext context,
    AlbumPictureBean data,
    int index,
  ) {
    final item = data.photoList[index];
    //取出所有图片
    final List<AlbumDetailItemBean> dataAll = [];
    for (var i = 0; i < state.photoList.value.length; i++) {
      dataAll.addAll(state.photoList.value[i].photoList.map((e) => e).toList());
    }
    final allIndex = dataAll.indexOf(item);

    return GestureDetector(
        onTap: () => logic.onItemDetailClick(dataAll, allIndex),
        child: AspectRatio(
          aspectRatio: 0.5617,
          child: Container(
            width: 106.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(16.h)),
              boxShadow: const [
                BoxShadow(
                  color: ColorUtil.color_1A000000,
                  offset: Offset(0, 0),
                  blurRadius: 2,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 8.h,
                  left: 8.w,
                  right: 8.w,
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(10.h)),
                    child: CachedNetworkImage(
                      imageUrl: item.image ?? '',
                      width: 80.w,
                      height: 80.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 6.h,
                  left: 3.w,
                  right: 2.w,
                  child: Text(
                    item.note ?? '',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: ColorUtil.color_908585,
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Positioned(
                  bottom: 0.h,
                  left: 0.w,
                  right: 0.w,
                  top: 0.h,
                  child: Obx(
                    () => Container(
                      color: Colors.white.withAlpha(
                          (!state.deleteList.contains(item.id) &&
                                  state.isDelete.value)
                              ? 125
                              : 0),
                    ),
                  ),
                ),
                Obx(
                  () => state.isDelete.value
                      ? Positioned(
                          right: 4.w,
                          top: 4.h,
                          child: Obx(
                            () => GestureDetector(
                              onTap: () => logic.onDeleteItemClick(item.id),
                              child: Image.asset(!state.deleteList
                                      .contains(item.id)
                                  ? 'assets/images/drip_detail_check_btn3.png'
                                  : 'assets/images/drip_detail_check_btn4.png'),
                            ),
                          ),
                        )
                      : const SizedBox(),
                ),
              ],
            ),
          ),
        ));
  }

  Widget _bottomWidget(BuildContext context) {
    return Obx(
      () => state.isDelete.value
          ? const SizedBox()
          : GestureDetector(
              onTap: logic.onAddClick,
              child: Container(
                padding: EdgeInsets.only(left: 37.w, right: 37.w),
                child: Container(
                  height: 54.h,
                  width: 300.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28.h),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/commemorate_btn_y.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      '+ 添加照片',
                      style: TextStyle(
                        color: ColorUtil.color_7C565B,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
