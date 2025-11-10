import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../constant/ColorUtil.dart';
import '../../../../utils/utils.dart';
import '../bean/make_list_bean.dart';
import '../core/utils/my_toast_util.dart';
import '../net/api.dart';
showVcmMakeRecordBottom(int activityId) {
  Get.bottomSheet(
    isScrollControlled: true,
    enableDrag: false,
    VcmMakeRecordBottom(activityId),
  );
}

/// 图纸工坊-制作记录
class VcmMakeRecordBottom extends StatefulWidget {

  int activityId;

  VcmMakeRecordBottom(this.activityId);

  @override
  State<StatefulWidget> createState() {
    return _VcmMakeRecordBottomState();
  }
}

class _VcmMakeRecordBottomState extends State<VcmMakeRecordBottom> {

  /// 当前页码
  var currentPage = 1;

  /// 每页条数
  var pageSize = 5;

  /// 总页数
  var totalPage = 0;

  /// 制作记录
  List<MakeListItem> makeList = [];

  @override
  void initState() {
    super.initState();
    doHttpGetMakeList(true);
  }

  @override
  void dispose() {
    super.dispose();
  }

  /// 获取制作记录
  doHttpGetMakeList(bool isFirst) {
    Api.post((client) {
      return client.makeList(widget.activityId, currentPage, pageSize);
    }).then((result) async {
      setState(() {
        if(result!.items != null && result.items!.isNotEmpty){
          if (isFirst) {
            int myTotal = result.total ?? 0;
            if (myTotal > pageSize) {
              totalPage = (myTotal / pageSize).ceil();
            } else {
              totalPage = 1;
            }
          }

          if (currentPage == 1) {
            makeList = result.items ?? [];
          } else {
            if (result.items!.isNotEmpty) {
              makeList = result.items ?? [];
            }
          }
        }
      });
    }).catchError((e) {
      if (e is RequestFailException) {
        MyToastUtil.showFormalToast(e.msg);
      } else {
        MyToastUtil.showFormalToast('网络请求出错辣~');
      }
    });
  }

  /// 上一页
  previousPage() {
    if(currentPage > 1){
      setState(() {
        currentPage -= 1;
      });
      doHttpGetMakeList(false);
    }
  }

  /// 下一页
  nextPage() {
    if(currentPage < totalPage){
      setState(() {
        currentPage += 1;
      });
      doHttpGetMakeList(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: GestureDetector(
            child: Container(
              color: Colors.transparent,
            ),
            onTap: (){
              Get.back();
            },
          ),
        ),
        Stack(
          children: [
            Container(
              width: double.infinity,
              height: 684.w,
              margin: EdgeInsets.only(top: 27.w),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                      'assets/images/vcm_make_record_bottom_bg.webp'),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: 144.w,),
                  Text(
                    '制作记录',
                    style: TextStyle(
                      color: ColorUtil.color_7C565B,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: "jnbbhFont",
                    ),
                  ),
                  SizedBox(height: 6.w,),
                  Text(
                    '可以在此处查看当期图纸工坊的制作记录呦～',
                    style: TextStyle(
                      color: ColorUtil.color_C19EA3,
                      fontSize: 13.sp,
                      fontFamily: "jcytFont",
                    ),
                  ),
                  SizedBox(height: 6.w,),
                  Image.asset(
                    'assets/images/vcm_make_record_bottom_hr.webp',
                    width: 343.w,
                    height: 1.w,
                    fit: BoxFit.fill,
                  ),
                  Expanded(
                    child: MediaQuery.removePadding(
                      context: Get.context!,
                      removeTop: true,
                      child: ListView.builder(
                        itemCount: makeList.length,
                        itemBuilder: (context, index) {
                          return _buildItem(index);
                        },
                      ),
                    ),
                  ),
                  _buildTurnPage()
                ],
              ),
            ),
            Positioned(
              right: 0,
              child: GestureDetector(
                child: Container(
                  padding: EdgeInsets.only(top: 87.w, left: 12.w),
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/vcm_make_record_bottom_close.webp',
                    width: 37.w,
                    height: 40.w,
                    fit: BoxFit.fill,
                  ),
                ),
                onTap: (){
                  Get.back();
                },
              ),
            )
          ],
        )
      ],
    );
  }

  /// Item  0ssr 1sr 其他r
  Widget _buildItem(int index){

    final dateTime = DateTime.fromMillisecondsSinceEpoch(makeList[index].createTime ?? 0);
    final formatter = DateFormat('yyyy-MM-dd    HH:mm:ss');

    return Container(
      width: 324.w,
      height: 65.w,
      margin: EdgeInsets.only(top: 16.w, left: 26.w, right: 26.w),
      padding: EdgeInsets.only(left: 8.w),
      decoration: BoxDecoration(
        color: makeList[index].grade == 3 ? ColorUtil.color_FFF7E2 : makeList[index].grade == 2 ? ColorUtil.color_F4FAFF : ColorUtil.color_F7FDF0,
        borderRadius: BorderRadius.circular(12.w),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 60.w,
                height: 60.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(99.w),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(
                      makeList[index].popImg ?? '',
                      width: 40.w,
                      height: 40.w,
                      fit: BoxFit.fill,
                    )
                  ],
                ),
              ),
              SizedBox(width: 4.w,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    makeList[index].name ?? '',
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: ColorUtil.color_7C565B,
                    ),
                  ),
                  SizedBox(height: 4.w,),
                  Text(
                    formatter.format(dateTime),
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: ColorUtil.color_7C565B,
                    ),
                  ),
                ],
              )
            ],
          ),
          Image.asset(
            makeList[index].grade == 3 ? 'assets/images/vcm_get_dialog_ssr.webp' : makeList[index].grade == 2 ? 'assets/images/vcm_get_dialog_sr.webp' : 'assets/images/vcm_get_dialog_r.webp',
            width: 74.w,
            height: 71.w,
            fit: BoxFit.fill,
          )
        ],
      ),
    );
  }

  /// 分页
  Widget _buildTurnPage(){
    return Container(
      width: double.infinity,
      height: 60.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            child: Container(
              padding: EdgeInsets.only(left: 50.w, right: 18.w, bottom: 20.w, top: 14.w),
              color: Colors.transparent,
              child: currentPage > 1 ? Image.asset(
                'assets/images/vcm_make_record_bottom_left.webp',
                width: 13.w,
                height: 17.w,
                fit: BoxFit.fill,
              ) : Container(
                width: 13.w,
              ),
            ),
            onTap: (){
              previousPage();
            },
          ),

          Text(
            '$currentPage/$totalPage',
            style: TextStyle(
                fontSize: 14.sp,
                color: ColorUtil.color_997A61
            ),
          ),

          GestureDetector(
            child: Container(
              padding: EdgeInsets.only(left: 18.w, right: 50.w, bottom: 20.w, top: 14.w),
              color: Colors.transparent,
              child: currentPage < totalPage ? Image.asset(
                'assets/images/vcm_make_record_bottom_right.webp',
                width: 13.w,
                height: 17.w,
                fit: BoxFit.fill,
              ) : Container(
                width: 13.w,
              ),
            ),
            onTap: (){
              nextPage();
            },
          ),
        ],
      ),
    );
  }
}
