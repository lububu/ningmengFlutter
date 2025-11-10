import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:mika/core/utils/aliyun_oss_util.dart';
import 'package:mika/core/utils/my_sp_util.dart';
import 'package:mika/core/utils/my_toast_util.dart';
import 'package:mika/dialog/public_dialog.dart';
import 'package:mika/net/api.dart';
import 'package:mika/utils/save_to_album.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';
import '../user/user_center.dart';
import '../utils/Analytics.dart';

showWorkshopSubmitBottom(
    Uint8List img, String decoration, int id, bool isChange, String name, String startTime,String endTime) {
  print("主题:$isChange");
  return Get.bottomSheet(
    isScrollControlled: true,
    enableDrag: false,
    WorkshopSubmitBottom(img, decoration, id, isChange,name,startTime,endTime),
  );
}

/// 周赛-提交作品
class WorkshopSubmitBottom extends StatefulWidget {
  ///截图
  Uint8List img;
  String decoration;
  int id;
  bool isChange;

  String name;
  String startTime;
  String endTime;

  WorkshopSubmitBottom(this.img, this.decoration, this.id, this.isChange, this.name, this.startTime, this.endTime);

  @override
  State<StatefulWidget> createState() {
    return _WorkshopSubmitBottomState();
  }
}

class _WorkshopSubmitBottomState extends State<WorkshopSubmitBottom> {
  final userCenter = Get.find<UserManager>();

  int startTime = 0;
  int endTime = 0;

  @override
  void initState() {
    super.initState();
    startTime = int.parse(widget.startTime);
    endTime = int.parse(widget.endTime);
  }

  var isLoading = false;

  submit() async {
    if (!widget.isChange) {
      MyToastUtil.showFormalToast("请装修房间后再提交哦");
      return;
    }

    ///提交图片
    if (isLoading) {
      return;
    }
    isLoading = true;
    showPublicNetWorkProgressDialog();
    final file = await SaveToAlbum.saveImageToPrivateDir(widget.img);
    if (file?.isNotEmpty != true) {
      MyToastUtil.showFormalToast("图片上传失败");
      closePublicNetWorkProgressDialog();
      return;
    }
    final results = await ALiYunOssUtil.uploadImage(filePath: file!);
    if (results.isEmpty) {
      MyToastUtil.showFormalToast("图片上传失败");
      closePublicNetWorkProgressDialog();
      return;
    }

    ///检查图片
    try {
      final result = await Api.postWithBase((client) {
        return client.checkImg(results);
      });
      if (result?.code != 200) {
        MyToastUtil.showFormalToast(result?.msg ?? "图片包含违规内容");
        closePublicNetWorkProgressDialog();
        return;
      }
    } catch (e) {
      print("检查出错：${e.toString()}");
      MyToastUtil.showFormalToast("图片上传失败");
      closePublicNetWorkProgressDialog();
      return;
    }

    try {
      final result = await Api.postWithBase((client) {
        return client.themeActivityJoin(
          widget.id,
          results,
          widget.decoration,
        );
      });
      closePublicNetWorkProgressDialog();
      if (result?.code == 200) {
        String? name = MySPUtil.get("subject_name");
        if(name != widget.name){
          MySPUtil.set('subject_name', widget.name);
          ssReportSSEEvent("subject_game_suc",
              parameters: {"subject_name": widget.name});
        }
        MyToastUtil.showFormalToast(result?.msg ?? "提交成功");
        Get.back(result: true);
      } else {
        MyToastUtil.showFormalToast(result?.msg ?? "提交失败");
      }
    } catch (e) {
      print(e);
      closePublicNetWorkProgressDialog();
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: GestureDetector(
            child: Container(
              color: Colors.transparent,
            ),
            onTap: () {
              Get.back();
            },
          ),
        ),
        Stack(
          children: [
            Column(
              children: [
                Container(
                  width: 375.w,
                  height: 149.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image:
                          AssetImage('assets/images/vote_bottom_top_img.webp'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  alignment: Alignment.center,
                  padding: EdgeInsets.only(top: 36.w),
                  child: Column(
                    children: [
                      Text(
                        widget.name,
                        style: TextStyle(
                            fontSize: 22.sp,
                            color: ColorUtil.color_7C565B,
                            fontWeight: FontWeight.w700,
                            fontFamily: FontFamily.jnbbhFont),
                      ),
                      Text(
                        '${formatTimestamp(startTime)}-${formatTimestamp(endTime)}',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: ColorUtil.color_7C565B,
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  color: Colors.white,
                  child: Column(
                    children: [
                      Container(
                        width: 276.w,
                        height: 466.w,
                        decoration: const BoxDecoration(
                          color: ColorUtil.color_FFE5AC,
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 249.w,
                              height: 446.w,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(14)),
                              ),
                              padding: EdgeInsets.all(2.w),
                              alignment: Alignment.center,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: Image.memory(
                                    width: 245.w,
                                    height: 442.w,
                                    widget.img,
                                    fit: BoxFit.cover),
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 31.w,
                      ),
                      Container(
                        padding: EdgeInsets.only(left: 32.w, right: 32.w),
                        color: Colors.white,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                Get.back();
                              },
                              child: Container(
                                width: 149.w,
                                height: 56.w,
                                padding: EdgeInsets.only(bottom: 3.w),
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        'assets/images/workshop_submit_bottom_left.webp'),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '返回',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    color: ColorUtil.color_7C565B,
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                submit();
                              },
                              child: Container(
                                width: 149.w,
                                height: 56.w,
                                padding: EdgeInsets.only(bottom: 3.w),
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        'assets/images/workshop_submit_bottom_right.webp'),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '确认提交',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    color: ColorUtil.color_7C565B,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 31.w,
                      ),
                    ],
                  ),
                )
              ],
            ),
            Positioned(
                top: 10.w,
                right: 0,
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    padding: EdgeInsets.all(7.w),
                    child: Image.asset(
                        width: 25.w,
                        height: 25.w,
                        fit: BoxFit.fill,
                        assetPath("phone_dialog_close.webp")),
                  ),
                )),
          ],
        )
      ],
    );
  }

  String formatTimestamp(int timestamp) {
    // 同样，根据时间戳单位调整单位换算
    final int timestampInMillis = timestamp; // 如果已经是毫秒，直接使用

    final date = DateTime.fromMillisecondsSinceEpoch(timestampInMillis);

    // 手动格式化，确保月份和日期为两位数[1](@ref)
    String year = date.year.toString();
    String month = date.month.toString().padLeft(2, '0'); // 补零
    String day = date.day.toString().padLeft(2, '0'); // 补零

    return '$year/$month/$day';
  }
}

